import 'package:flutter_riverpod/flutter_riverpod.dart';
class BookingProvider extends StateNotifier<AsyncValue<void>> {
  BookingProvider() : super(const AsyncData(null));
  Future<void> createBooking(Map<String, dynamic> data) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(seconds: 1));
    state = const AsyncData(null);
  }
}
final bookingProvider = StateNotifierProvider<BookingProvider, AsyncValue<void>>((ref) => BookingProvider());
