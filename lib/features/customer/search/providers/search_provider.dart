import 'package:flutter_riverpod/flutter_riverpod.dart';
class SearchProvider extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  SearchProvider() : super(const AsyncData([]));
  Future<void> search(String query) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(milliseconds: 500));
    state = const AsyncData([]);
  }
}
final searchProvider = StateNotifierProvider<SearchProvider, AsyncValue<List<Map<String, dynamic>>>>((ref) => SearchProvider());
