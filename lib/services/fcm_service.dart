import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../core/storage/secure_storage.dart';
import '../core/network/dio_client.dart';
import '../core/constants/api_endpoints.dart';

class FcmService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();
  final SecureStorage _storage;
  final DioClient _dioClient;

  FcmService(this._storage, this._dioClient);

  Future<void> initialize() async {
    await _requestPermission();
    await _initLocalNotifications();
    await _setupMessageHandlers();
    final token = await _messaging.getToken();
    if (token != null) {
      await _saveFcmToken(token);
    }
    _messaging.onTokenRefresh.listen(_saveFcmToken);
  }

  Future<void> _requestPermission() async {
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
  }

  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _localNotifications.initialize(settings);
  }

  Future<void> _setupMessageHandlers() async {
    FirebaseMessaging.onMessage.listen((message) {
      _showLocalNotification(message);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      // Handle notification tap - navigate to relevant screen
    });

    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      // Handle initial message
    }
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    const androidDetails = AndroidNotificationDetails(
      'pronto_channel',
      'Pronto Notifications',
      channelDescription: 'Notifications from Pronto',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );
    const details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );
    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
    );
  }

  Future<void> _saveFcmToken(String token) async {
    final authToken = await _storage.getAccessToken();
    if (authToken != null) {
      try {
        await _dioClient.dio.put(
          ApiEndpoints.customerProfile,
          data: {'fcmToken': token},
          options: Options(headers: {'Authorization': 'Bearer $authToken'}),
        );
      } catch (_) {}
    }
  }

  Future<String?> getToken() async {
    return await _messaging.getToken();
  }
}
