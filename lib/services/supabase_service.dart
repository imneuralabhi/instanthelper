import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/services.dart';
import '../models/booking_model.dart';
import '../models/wallet_model.dart';
import '../models/worker_model.dart';

/// Centralised Supabase data-access layer.
///
/// All methods are static so they can be called without instantiation.
/// Each method wraps its Supabase call in try/catch and returns a safe
/// fallback ([]/0/null) on error so callers never receive uncaught exceptions.
class SupabaseService {
  SupabaseService._(); // prevent instantiation

  static SupabaseClient get _client => Supabase.instance.client;

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Converts a Supabase snake_case row map to the camelCase keys expected by
  /// the model [fromJson] factories.
  static Map<String, dynamic> _toCamel(Map<String, dynamic> row) {
    final result = <String, dynamic>{};
    for (final entry in row.entries) {
      result[_snakeToCamel(entry.key)] = entry.value;
    }
    return result;
  }

  static String _snakeToCamel(String input) {
    final parts = input.split('_');
    if (parts.length == 1) return input;
    return parts.first +
        parts
            .skip(1)
            .map((p) => p[0].toUpperCase() + p.substring(1))
            .join('');
  }

  // ---------------------------------------------------------------------------
  // Services
  // ---------------------------------------------------------------------------

  /// Fetches all active services from the [services] table. Returns null on error.
  static Future<List<Service>?> fetchServices({
    String? category,
  }) async {
    try {
      var query = _client
          .from('services')
          .select();

      if (category != null && category.isNotEmpty) {
        query = query.eq('category', category);
      }

      final rows = await query.limit(100);
      debugPrint('[SupabaseService.fetchServices] raw count: ${rows.length}');
      return (rows as List)
          .map((r) => Service.fromSupabase(r as Map<String, dynamic>))
          .toList();
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchServices] ERROR: $e\n$st');
      return null;
    }
  }

  // ---------------------------------------------------------------------------
  // Bookings
  // ---------------------------------------------------------------------------

  /// Creates a new booking row and returns the raw DB row as a [Map].
  ///
  /// [data] should be a map with snake_case column names matching the DB schema.
  /// Returns the raw row so callers can read `id`, `service_name`, etc. directly
  /// without relying on [BookingModel] (whose fields don't match this table).
  static Future<Map<String, dynamic>?> createBooking(
      Map<String, dynamic> data) async {
    try {
      final row = await _client
          .from('bookings')
          .insert(data)
          .select()
          .single();
      return row;
    } catch (e, st) {
      debugPrint('[SupabaseService.createBooking] $e\n$st');
      return null;
    }
  }

  /// Fetches all bookings for [userId], ordered newest-first.
  static Future<List<BookingModel>> fetchBookings(String userId) async {
    try {
      final rows = await _client
          .from('bookings')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);
      return (rows as List)
          .map((r) => BookingModel.fromJson(_toCamel(r as Map<String, dynamic>)))
          .toList();
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchBookings] $e\n$st');
      return [];
    }
  }

  // ---------------------------------------------------------------------------
  // Wallet
  // ---------------------------------------------------------------------------

  /// Returns the wallet balance for [userId]. Returns 0.0 on error.
  static Future<double> fetchBalance(String userId) async {
    try {
      final row = await _client
          .from('wallets')
          .select('balance, cashback')
          .eq('owner_id', userId)
          .maybeSingle();

      if (row == null) return 0.0;
      final balance = (row['balance'] as num?)?.toDouble() ?? 0.0;
      final cashback = (row['cashback'] as num?)?.toDouble() ?? 0.0;
      return balance + cashback;
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchBalance] $e\n$st');
      return 0.0;
    }
  }

  /// Credits [amount] to the wallet belonging to [userId].
  ///
  /// Performs an RPC call to `recharge_wallet(p_user_id, p_amount)` so the
  /// balance update and transaction insertion happen atomically in the DB.
  /// Returns the updated balance, or 0.0 on failure.
  static Future<double> rechargeWallet({
    required String userId,
    required double amount,
    String? referenceId,
  }) async {
    try {
      final result = await _client.rpc('recharge_wallet', params: {
        'p_user_id': userId,
        'p_amount': amount,
        if (referenceId != null) 'p_reference_id': referenceId,
      });
      return (result as num?)?.toDouble() ?? 0.0;
    } catch (e, st) {
      debugPrint('[SupabaseService.rechargeWallet] $e\n$st');
      return 0.0;
    }
  }

  // ---------------------------------------------------------------------------
  // Transactions
  // ---------------------------------------------------------------------------

  /// Fetches all transactions for the wallet owned by [userId].
  static Future<List<TransactionModel>> fetchTransactions(
      String userId) async {
    try {
      // First resolve the wallet id for this user.
      final walletRow = await _client
          .from('wallets')
          .select('id')
          .eq('owner_id', userId)
          .maybeSingle();

      if (walletRow == null) return [];

      final walletId = walletRow['id'] as String;

      final rows = await _client
          .from('transactions')
          .select()
          .eq('wallet_id', walletId)
          .order('created_at', ascending: false);

      return (rows as List)
          .map((r) =>
              TransactionModel.fromJson(_toCamel(r as Map<String, dynamic>)))
          .toList();
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchTransactions] $e\n$st');
      return [];
    }
  }

  // ---------------------------------------------------------------------------
  // Workers
  // ---------------------------------------------------------------------------

  /// Queries workers table for an online, available worker matching the
  /// service category. Uses the DB column [service_type] (not 'category').
  static Future<Worker?> fetchWorkerByCategory(String category) async {
    try {
      final rows = await _client
          .from('workers')
          .select()
          .eq('is_online', true)
          .eq('service_type', category)   // DB column is service_type
          .eq('status', 'available')      // only pick free workers
          .limit(1);

      if (rows == null || (rows as List).isEmpty) {
        return null;
      }
      return Worker.fromJson(_toCamel(rows.first as Map<String, dynamic>));
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchWorkerByCategory] ERROR: $e\n$st');
      return null;
    }
  }

  /// Assigns [workerName] to the booking's [professional_name] column
  /// (the actual column that exists in the DB) and marks the worker as busy.
  static Future<bool> assignWorker(
    String bookingId,
    String workerId,
    String workerName,
  ) async {
    try {
      // Write the worker's name into the booking row
      await _client
          .from('bookings')
          .update({'professional_name': workerName})
          .eq('id', bookingId);

      // Mark the worker as busy so they won't be double-assigned
      await _client
          .from('workers')
          .update({'status': 'busy'})
          .eq('id', workerId);

      return true;
    } catch (e, st) {
      debugPrint('[SupabaseService.assignWorker] ERROR: $e\n$st');
      return false;
    }
  }

  /// Fetches a specific booking by its ID.
  static Future<BookingModel?> fetchBookingById(String bookingId) async {
    try {
      final row = await _client
          .from('bookings')
          .select()
          .eq('id', bookingId)
          .maybeSingle();

      if (row == null) return null;
      return BookingModel.fromJson(_toCamel(row as Map<String, dynamic>));
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchBookingById] ERROR: $e\n$st');
      return null;
    }
  }

  /// Fetches a worker by their ID.
  static Future<Worker?> fetchWorkerById(String workerId) async {
    try {
      final row = await _client
          .from('workers')
          .select()
          .eq('id', workerId)
          .maybeSingle();

      if (row == null) return null;
      return Worker.fromJson(_toCamel(row as Map<String, dynamic>));
    } catch (e, st) {
      debugPrint('[SupabaseService.fetchWorkerById] ERROR: $e\n$st');
      return null;
    }
  }
}
