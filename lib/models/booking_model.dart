class BookingModel {
  final String id;
  final String bookingNumber;
  final String userId;
  final String? workerId;
  final String serviceId;
  final String addressId;
  final String? slotId;
  final String status;
  final DateTime? scheduledAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final double baseAmount;
  final double discountAmount;
  final double finalAmount;
  final String? paymentMethod;
  final String paymentStatus;
  final String? couponCode;
  final String? notes;
  final String? completionImageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BookingModel({
    required this.id,
    required this.bookingNumber,
    required this.userId,
    this.workerId,
    required this.serviceId,
    required this.addressId,
    this.slotId,
    this.status = 'REQUESTED',
    this.scheduledAt,
    this.startedAt,
    this.completedAt,
    required this.baseAmount,
    this.discountAmount = 0,
    required this.finalAmount,
    this.paymentMethod,
    this.paymentStatus = 'PENDING',
    this.couponCode,
    this.notes,
    this.completionImageUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    // Derive a short display number from the UUID if bookingNumber is absent
    final rawId = json['id'] as String? ?? '';
    final displayNumber = json['bookingNumber'] as String? ??
        (rawId.length >= 6
            ? 'BK${rawId.substring(0, 6).toUpperCase()}'
            : 'BK000000');

    return BookingModel(
      id: rawId,
      bookingNumber: displayNumber,
      userId: json['userId'] as String? ?? '',
      workerId: json['workerId'] as String?,
      // Simplified schema stores name, not a FK id
      serviceId: json['serviceId'] as String? ??
          json['serviceName'] as String? ?? '',
      addressId: json['addressId'] as String? ?? '',
      slotId: json['slotId'] as String?,
      status: json['status'] as String? ?? 'REQUESTED',
      scheduledAt: json['scheduledAt'] != null
          ? DateTime.tryParse(json['scheduledAt'] as String)
          : null,
      startedAt: json['startedAt'] != null
          ? DateTime.tryParse(json['startedAt'] as String)
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.tryParse(json['completedAt'] as String)
          : null,
      // Simplified schema has a single 'amount' column
      baseAmount: (json['baseAmount'] as num?)?.toDouble() ??
          (json['amount'] as num?)?.toDouble() ?? 0,
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0,
      finalAmount: (json['finalAmount'] as num?)?.toDouble() ??
          (json['amount'] as num?)?.toDouble() ?? 0,
      paymentMethod: json['paymentMethod'] as String?,
      paymentStatus: json['paymentStatus'] as String? ?? 'PENDING',
      couponCode: json['couponCode'] as String?,
      notes: json['notes'] as String?,
      completionImageUrl: json['completionImageUrl'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'] as String) ?? now
          : now,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String) ?? now
          : now,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingNumber': bookingNumber,
      'userId': userId,
      'workerId': workerId,
      'serviceId': serviceId,
      'addressId': addressId,
      'slotId': slotId,
      'status': status,
      'scheduledAt': scheduledAt?.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'baseAmount': baseAmount,
      'discountAmount': discountAmount,
      'finalAmount': finalAmount,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'couponCode': couponCode,
      'notes': notes,
      'completionImageUrl': completionImageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  bool get isActive => !['COMPLETED', 'CANCELLED'].contains(status);
  bool get canCancel => ['REQUESTED', 'ACCEPTED'].contains(status);
  bool get isAssigned => workerId != null;

  String getStatusLabel() {
    switch (status) {
      case 'REQUESTED':
        return 'Requested';
      case 'ACCEPTED':
        return 'Accepted';
      case 'ON_THE_WAY':
        return 'On the way';
      case 'ARRIVED':
        return 'Arrived';
      case 'IN_PROGRESS':
        return 'In Progress';
      case 'COMPLETED':
        return 'Completed';
      case 'CANCELLED':
        return 'Cancelled';
      default:
        return status;
    }
  }
}
