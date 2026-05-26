import 'package:flutter_riverpod/flutter_riverpod.dart';
class ChatProvider extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  ChatProvider() : super(const AsyncData([]));
  void sendMessage(String text) {
    final prev = (state as AsyncData).value;
    state = AsyncData([...prev, {'text': text, 'sender': 'customer', 'time': 'Now'}]);
  }
}
final chatProvider = StateNotifierProvider<ChatProvider, AsyncValue<List<Map<String, dynamic>>>>((ref) => ChatProvider());
