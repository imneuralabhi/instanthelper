import 'package:flutter_riverpod/flutter_riverpod.dart';
class ReferralProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  ReferralProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async { state = const AsyncData({'code': 'PRONTO2024', 'referrals': []}); }
}
final referralProvider = StateNotifierProvider<ReferralProvider, AsyncValue<Map<String, dynamic>>>((ref) => ReferralProvider());
