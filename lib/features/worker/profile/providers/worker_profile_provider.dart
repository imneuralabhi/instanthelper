import 'package:flutter_riverpod/flutter_riverpod.dart';
class WorkerProfileProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  WorkerProfileProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async { state = const AsyncData({'name': 'Rajesh Kumar', 'workerId': 'WRK1024', 'rating': 4.8, 'totalJobs': 342}); }
}
final workerProfileProvider = StateNotifierProvider<WorkerProfileProvider, AsyncValue<Map<String, dynamic>>>((ref) => WorkerProfileProvider());
