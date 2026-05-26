import 'package:flutter_riverpod/flutter_riverpod.dart';
class WorkerDashboardProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  WorkerDashboardProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async { state = const AsyncData({'available': true, 'earnings': {'today': 450, 'week': 2800, 'month': 12500}}); }
  Future<void> toggleAvailability(bool available) async { state = const AsyncLoading(); await Future.delayed(const Duration(milliseconds: 500)); final prev = (state as AsyncData).value; state = AsyncData({...prev, 'available': available}); }
}
final workerDashboardProvider = StateNotifierProvider<WorkerDashboardProvider, AsyncValue<Map<String, dynamic>>>((ref) => WorkerDashboardProvider());
