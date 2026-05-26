import 'package:flutter_riverpod/flutter_riverpod.dart';
class RatingProvider extends StateNotifier<AsyncValue<void>> {
  RatingProvider() : super(const AsyncData(null));
  Future<void> submitReview(String bookingId, String workerId, int rating, String comment) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(seconds: 1));
    state = const AsyncData(null);
  }
}
final ratingProvider = StateNotifierProvider<RatingProvider, AsyncValue<void>>((ref) => RatingProvider());
