class WorkerModel {
  final String id;
  final String workerId;
  final String name;
  final String phone;
  final String? email;
  final String? profileImageUrl;
  final bool isAvailable;
  final bool isVerified;
  final double rating;
  final int totalJobs;
  final String? fcmToken;
  final DateTime createdAt;
  final DateTime updatedAt;

  const WorkerModel({
    required this.id,
    required this.workerId,
    required this.name,
    required this.phone,
    this.email,
    this.profileImageUrl,
    this.isAvailable = false,
    this.isVerified = false,
    this.rating = 0.0,
    this.totalJobs = 0,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  factory WorkerModel.fromJson(Map<String, dynamic> json) {
    return WorkerModel(
      id: json['id'] as String,
      workerId: json['workerId'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      isAvailable: json['isAvailable'] as bool? ?? false,
      isVerified: json['isVerified'] as bool? ?? false,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalJobs: json['totalJobs'] as int? ?? 0,
      fcmToken: json['fcmToken'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'workerId': workerId,
      'name': name,
      'phone': phone,
      'email': email,
      'profileImageUrl': profileImageUrl,
      'isAvailable': isAvailable,
      'isVerified': isVerified,
      'rating': rating,
      'totalJobs': totalJobs,
      'fcmToken': fcmToken,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  WorkerModel copyWith({
    String? id,
    String? workerId,
    String? name,
    String? phone,
    String? email,
    String? profileImageUrl,
    bool? isAvailable,
    bool? isVerified,
    double? rating,
    int? totalJobs,
    String? fcmToken,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WorkerModel(
      id: id ?? this.id,
      workerId: workerId ?? this.workerId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      isVerified: isVerified ?? this.isVerified,
      rating: rating ?? this.rating,
      totalJobs: totalJobs ?? this.totalJobs,
      fcmToken: fcmToken ?? this.fcmToken,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get firstName => name.split(' ').first;
  String get initials => name.isNotEmpty
      ? name.split(' ').map((e) => e.isNotEmpty ? e[0] : '').take(2).join().toUpperCase()
      : 'W';
}
