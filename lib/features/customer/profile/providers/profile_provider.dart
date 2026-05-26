import 'package:flutter_riverpod/flutter_riverpod.dart';
class ProfileProvider extends StateNotifier<AsyncValue<Map<String, dynamic>>> {
  ProfileProvider() : super(const AsyncLoading()) { _load(); }
  Future<void> _load() async { state = const AsyncData({'name': 'John Doe', 'phone': '+91 9876543210'}); }
}
final profileProvider = StateNotifierProvider<ProfileProvider, AsyncValue<Map<String, dynamic>>>((ref) => ProfileProvider());
