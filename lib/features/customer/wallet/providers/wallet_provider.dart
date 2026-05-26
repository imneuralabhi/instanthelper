import 'package:flutter_riverpod/flutter_riverpod.dart';
class WalletProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  WalletProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async { state = const AsyncData({'balance': 1250.0, 'cashback': 150.0}); }
}
final walletProvider = StateNotifierProvider<WalletProvider, AsyncValue<Map<String, dynamic>>>((ref) => WalletProvider());
