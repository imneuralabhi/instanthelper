class SlotModel {
  final String id;
  final String serviceId;
  final DateTime slotDate;
  final DateTime slotTime;
  final bool isAvailable;
  final int maxBookings;
  final int currentBookings;

  const SlotModel({
    required this.id,
    required this.serviceId,
    required this.slotDate,
    required this.slotTime,
    this.isAvailable = true,
    this.maxBookings = 3,
    this.currentBookings = 0,
  });

  factory SlotModel.fromJson(Map<String, dynamic> json) {
    return SlotModel(
      id: json['id'] as String,
      serviceId: json['serviceId'] as String,
      slotDate: DateTime.parse(json['slotDate'] as String),
      slotTime: DateTime.parse(json['slotTime'] as String),
      isAvailable: json['isAvailable'] as bool? ?? true,
      maxBookings: json['maxBookings'] as int? ?? 3,
      currentBookings: json['currentBookings'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceId': serviceId,
      'slotDate': slotDate.toIso8601String(),
      'slotTime': slotTime.toIso8601String(),
      'isAvailable': isAvailable,
      'maxBookings': maxBookings,
      'currentBookings': currentBookings,
    };
  }

  int get remainingSlots => maxBookings - currentBookings;
  bool get isFull => currentBookings >= maxBookings;
  String get timeLabel => '${slotTime.hour.toString().padLeft(2, '0')}:${slotTime.minute.toString().padLeft(2, '0')}';
}
