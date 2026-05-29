class Worker {
  final String id;
  final String name;
  final double rating;
  final String category;
  final bool isOnline;
  final String avatarUrl;
  final String phone;

  const Worker({
    required this.id,
    required this.name,
    required this.rating,
    required this.category,
    required this.isOnline,
    required this.avatarUrl,
    required this.phone,
  });

  factory Worker.fromJson(Map<String, dynamic> r) {
    return Worker(
      id: r['id'] as String? ?? '',
      name: r['name'] as String? ?? '',
      rating: (r['rating'] as num?)?.toDouble() ?? 0.0,
      // DB column is 'service_type' → camelCase becomes 'serviceType'
      category: r['serviceType'] as String? ?? r['category'] as String? ?? '',
      isOnline: r['isOnline'] as bool? ?? r['is_online'] as bool? ?? false,
      avatarUrl: r['avatarUrl'] as String? ?? r['avatar_url'] as String? ?? '',
      phone: r['phone'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rating': rating,
      'category': category,
      'isOnline': isOnline,
      'avatarUrl': avatarUrl,
      'phone': phone,
    };
  }
}
