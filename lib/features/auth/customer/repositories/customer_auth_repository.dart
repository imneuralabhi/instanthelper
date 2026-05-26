import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/auth_service.dart';

class CustomerAuthRepository {
  final AuthService _authService;
  CustomerAuthRepository(this._authService);
  Future<bool> sendOtp(String phone) => _authService.sendOtp(phone).then((_) => true).catchError((_) => false);
  Future<bool> verifyOtp(String phone, String otp) => _authService.verifyOtp(phone, otp).then((_) => true).catchError((_) => false);
  Future<void> logout() => _authService.logout();
}

final customerAuthRepositoryProvider = Provider<CustomerAuthRepository>((ref) {
  return CustomerAuthRepository(ref.watch(authServiceProvider));
});
