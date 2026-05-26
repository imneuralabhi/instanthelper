import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'dart:async';

class SocketService {
  IO.Socket? _socket;
  final StreamController<Map<String, dynamic>> _messageController =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get messageStream => _messageController.stream;

  bool get isConnected => _socket?.connected ?? false;

  void connect({
    required String baseUrl,
    required String userId,
    required String userRole,
  }) {
    if (_socket != null && _socket!.connected) return;

    final socketUrl = baseUrl.replaceAll('https://', 'wss://').replaceAll('http://', 'ws://');

    _socket = IO.io(
      socketUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .disableAutoConnect()
          .setQuery({'userId': userId, 'role': userRole})
          .build(),
    );

    _socket!.onConnect((_) {});

    _socket!.onDisconnect((_) {});

    _socket!.on('chat-message', (data) {
      if (data is Map) {
        _messageController.add(Map<String, dynamic>.from(data));
      }
    });

    _socket!.on('booking-update', (data) {
      if (data is Map) {
        _messageController.add(Map<String, dynamic>.from(data));
      }
    });

    _socket!.connect();
  }

  void sendMessage({
    required String bookingId,
    required String senderId,
    required String senderType,
    required String message,
  }) {
    if (!isConnected) return;
    _socket!.emit('send-message', {
      'bookingId': bookingId,
      'senderId': senderId,
      'senderType': senderType,
      'message': message,
    });
  }

  void joinRoom(String bookingId) {
    if (!isConnected) return;
    _socket!.emit('join-room', {'bookingId': bookingId});
  }

  void leaveRoom(String bookingId) {
    if (!isConnected) return;
    _socket!.emit('leave-room', {'bookingId': bookingId});
  }

  void sendTypingStatus(String bookingId, String userId) {
    if (!isConnected) return;
    _socket!.emit('typing', {'bookingId': bookingId, 'userId': userId});
  }

  void disconnect() {
    _socket?.disconnect();
    _socket = null;
  }

  void dispose() {
    disconnect();
    _messageController.close();
  }
}
