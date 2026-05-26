import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../services/auth_service.dart';

class CustomerAuthState {
  final bool isLoading;
  final String? error;
  final bool isAuthenticated;

  const CustomerAuthState({
    this.isLoading = false,
    this.error,
    this.isAuthenticated = false,
  });

  CustomerAuthState copyWith({bool? isLoading, String? error, bool? isAuthenticated}) {
    return CustomerAuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class CustomerAuthProvider extends StateNotifier<CustomerAuthState> {
  final AuthService _authService;

  CustomerAuthProvider(this._authService) : super(const CustomerAuthState());

  Future<bool> sendOtp(String phone) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _authService.sendOtp(phone);
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> verifyOtp(String phone, String otp) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _authService.verifyOtp(phone, otp);
      state = const CustomerAuthState(isLoading: false, isAuthenticated: true);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    state = const CustomerAuthState();
  }
}

final customerAuthProvider =
    StateNotifierProvider<CustomerAuthProvider, CustomerAuthState>((ref) {
  return CustomerAuthProvider(ref.watch(authServiceProvider));
});
