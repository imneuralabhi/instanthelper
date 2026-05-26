class ServiceModel {
  final String id;
  final String name;
  final String category;
  final String description;
  final String? imageUrl;
  final double basePrice;
  final double? discountedPrice;
  final int durationMinutes;
  final double rating;
  final bool isActive;
  final bool isHot;
  final DateTime createdAt;

  const ServiceModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    this.imageUrl,
    required this.basePrice,
    this.discountedPrice,
    this.durationMinutes = 60,
    this.rating = 0.0,
    this.isActive = true,
    this.isHot = false,
    required this.createdAt,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
      basePrice: (json['basePrice'] as num).toDouble(),
      discountedPrice: json['discountedPrice'] != null
          ? (json['discountedPrice'] as num).toDouble()
          : null,
      durationMinutes: json['durationMinutes'] as int? ?? 60,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isActive: json['isActive'] as bool? ?? true,
      isHot: json['isHot'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'imageUrl': imageUrl,
      'basePrice': basePrice,
      'discountedPrice': discountedPrice,
      'durationMinutes': durationMinutes,
      'rating': rating,
      'isActive': isActive,
      'isHot': isHot,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  ServiceModel copyWith({
    String? id,
    String? name,
    String? category,
    String? description,
    String? imageUrl,
    double? basePrice,
    double? discountedPrice,
    int? durationMinutes,
    double? rating,
    bool? isActive,
    bool? isHot,
    DateTime? createdAt,
  }) {
    return ServiceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      basePrice: basePrice ?? this.basePrice,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      rating: rating ?? this.rating,
      isActive: isActive ?? this.isActive,
      isHot: isHot ?? this.isHot,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  double get effectivePrice => discountedPrice ?? basePrice;
  int get discountPercent => discountedPrice != null
      ? ((basePrice - discountedPrice!) / basePrice * 100).round()
      : 0;
  bool get hasDiscount => discountedPrice != null && discountedPrice! < basePrice;
}
