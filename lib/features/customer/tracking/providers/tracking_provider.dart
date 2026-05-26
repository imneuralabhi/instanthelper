import 'package:flutter_riverpod/flutter_riverpod.dart';
class TrackingProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  TrackingProvider(String bookingId) : super(const AsyncLoading()) { _load(bookingId); }
  Future<void> _load(String bookingId) async {
    state = const AsyncData({'status': 'ON_THE_WAY', 'eta': '15 min', 'workerName': 'Rajesh Kumar'});
  }
  Future<void> cancelBooking(String bookingId) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(milliseconds: 500));
    state = const AsyncData({'status': 'CANCELLED', 'eta': '', 'workerName': ''});
  }
}
final trackingProvider = StateNotifierProvider.family<TrackingProvider, AsyncValue<Map<String, dynamic>>, String>((ref, id) => TrackingProvider(id));
