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
    return BookingModel(
      id: json['id'] as String,
      bookingNumber: json['bookingNumber'] as String,
      userId: json['userId'] as String,
      workerId: json['workerId'] as String?,
      serviceId: json['serviceId'] as String,
      addressId: json['addressId'] as String,
      slotId: json['slotId'] as String?,
      status: json['status'] as String? ?? 'REQUESTED',
      scheduledAt: json['scheduledAt'] != null
          ? DateTime.parse(json['scheduledAt'] as String)
          : null,
      startedAt: json['startedAt'] != null
          ? DateTime.parse(json['startedAt'] as String)
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      baseAmount: (json['baseAmount'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num?)?.toDouble() ?? 0,
      finalAmount: (json['finalAmount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String?,
      paymentStatus: json['paymentStatus'] as String? ?? 'PENDING',
      couponCode: json['couponCode'] as String?,
      notes: json['notes'] as String?,
      completionImageUrl: json['completionImageUrl'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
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
