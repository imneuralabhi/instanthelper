import 'package:flutter_riverpod/flutter_riverpod.dart';
class JobProvider extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  JobProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async {
    state = const AsyncData([{'id': 'job-1', 'service': 'Home Cleaning', 'status': 'PENDING', 'date': '2024-01-20'}]);
  }
  Future<void> acceptJob(String id) async { state = const AsyncLoading(); await Future.delayed(const Duration(milliseconds: 500)); _load(); }
  Future<void> rejectJob(String id) async { state = const AsyncLoading(); await Future.delayed(const Duration(milliseconds: 500)); _load(); }
}
final jobProvider = StateNotifierProvider<JobProvider, AsyncValue<List<Map<String, dynamic>>>>((ref) => JobProvider());
