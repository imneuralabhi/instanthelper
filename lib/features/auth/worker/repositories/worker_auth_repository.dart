import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/auth_service.dart';

class WorkerAuthRepository {
  final AuthService _authService;
  WorkerAuthRepository(this._authService);
  Future<bool> login(String workerId, String password) => _authService.workerLogin(workerId, password).then((_) => true).catchError((_) => false);
  Future<void> logout() => _authService.logout();
}

final workerAuthRepositoryProvider = Provider<WorkerAuthRepository>((ref) {
  return WorkerAuthRepository(ref.watch(authServiceProvider));
});
