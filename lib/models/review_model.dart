class ReviewModel {
  final String id;
  final String bookingId;
  final String userId;
  final String workerId;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.workerId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      userId: json['userId'] as String,
      workerId: json['workerId'] as String,
      rating: json['rating'] as int,
      comment: json['comment'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingId': bookingId,
      'userId': userId,
      'workerId': workerId,
      'rating': rating,
      'comment': comment,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class ReferralModel {
  final String id;
  final String referrerId;
  final String referredUserId;
  final double rewardAmount;
  final bool isRewarded;
  final DateTime createdAt;

  const ReferralModel({
    required this.id,
    required this.referrerId,
    required this.referredUserId,
    this.rewardAmount = 50.0,
    this.isRewarded = false,
    required this.createdAt,
  });

  factory ReferralModel.fromJson(Map<String, dynamic> json) {
    return ReferralModel(
      id: json['id'] as String,
      referrerId: json['referrerId'] as String,
      referredUserId: json['referredUserId'] as String,
      rewardAmount: (json['rewardAmount'] as num?)?.toDouble() ?? 50.0,
      isRewarded: json['isRewarded'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'referrerId': referrerId,
      'referredUserId': referredUserId,
      'rewardAmount': rewardAmount,
      'isRewarded': isRewarded,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class ChatMessageModel {
  final String id;
  final String bookingId;
  final String senderId;
  final String senderType;
  final String? message;
  final String? imageUrl;
  final bool isRead;
  final DateTime createdAt;

  const ChatMessageModel({
    required this.id,
    required this.bookingId,
    required this.senderId,
    required this.senderType,
    this.message,
    this.imageUrl,
    this.isRead = false,
    required this.createdAt,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'] as String,
      bookingId: json['bookingId'] as String,
      senderId: json['senderId'] as String,
      senderType: json['senderType'] as String,
      message: json['message'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isRead: json['isRead'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingId': bookingId,
      'senderId': senderId,
      'senderType': senderType,
      'message': message,
      'imageUrl': imageUrl,
      'isRead': isRead,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  bool get isImage => imageUrl != null && imageUrl!.isNotEmpty;
}

class OfferBannerModel {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String ctaText;
  final String ctaAction;
  final bool isActive;
  final int displayOrder;
  final DateTime createdAt;

  const OfferBannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.ctaText,
    required this.ctaAction,
    this.isActive = true,
    this.displayOrder = 0,
    required this.createdAt,
  });

  factory OfferBannerModel.fromJson(Map<String, dynamic> json) {
    return OfferBannerModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      imageUrl: json['imageUrl'] as String,
      ctaText: json['ctaText'] as String,
      ctaAction: json['ctaAction'] as String,
      isActive: json['isActive'] as bool? ?? true,
      displayOrder: json['displayOrder'] as int? ?? 0,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'imageUrl': imageUrl,
      'ctaText': ctaText,
      'ctaAction': ctaAction,
      'isActive': isActive,
      'displayOrder': displayOrder,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
