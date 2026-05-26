import 'package:flutter_riverpod/flutter_riverpod.dart';
class EarningsProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  EarningsProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async { state = const AsyncData({'total': 12500, 'pending': 1200, 'withdrawn': 8000}); }
  Future<void> requestWithdrawal(double amount) async { state = const AsyncLoading(); await Future.delayed(const Duration(seconds: 1)); _load(); }
}
final earningsProvider = StateNotifierProvider<EarningsProvider, AsyncValue<Map<String, dynamic>>>((ref) => EarningsProvider());
