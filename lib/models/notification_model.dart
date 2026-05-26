class NotificationModel {
  final String id;
  final String? userId;
  final String? workerId;
  final String title;
  final String body;
  final String? type;
  final bool isRead;
  final Map<String, dynamic>? payload;
  final DateTime createdAt;

  const NotificationModel({
    required this.id,
    this.userId,
    this.workerId,
    required this.title,
    required this.body,
    this.type,
    this.isRead = false,
    this.payload,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] as String,
      userId: json['userId'] as String?,
      workerId: json['workerId'] as String?,
      title: json['title'] as String,
      body: json['body'] as String,
      type: json['type'] as String?,
      isRead: json['isRead'] as bool? ?? false,
      payload: json['payload'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'workerId': workerId,
      'title': title,
      'body': body,
      'type': type,
      'isRead': isRead,
      'payload': payload,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  IconData get typeIcon {
    switch (type) {
      case 'BOOKING':
        return Icons.calendar_today_rounded;
      case 'PAYMENT':
        return Icons.payment_rounded;
      case 'CHAT':
        return Icons.chat_rounded;
      case 'PROMOTION':
        return Icons.local_offer_rounded;
      case 'REFERRAL':
        return Icons.card_giftcard_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }
}
