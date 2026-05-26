import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/auth_service.dart';

class WorkerAuthState {
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  const WorkerAuthState({
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  WorkerAuthState copyWith({bool? isLoading, String? error, bool? isAuthenticated}) {
    return WorkerAuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class WorkerAuthProvider extends StateNotifier<WorkerAuthState> {
  final AuthService _authService;

  WorkerAuthProvider(this._authService) : super(const WorkerAuthState());

  Future<bool> login(String workerId, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _authService.workerLogin(workerId, password);
      state = const WorkerAuthState(isLoading: false, isAuthenticated: true);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    state = const WorkerAuthState();
  }
}

final workerAuthProvider =
    StateNotifierProvider<WorkerAuthProvider, WorkerAuthState>((ref) {
  return WorkerAuthProvider(ref.watch(authServiceProvider));
});
