class Service {
  final String id;
  final String name;
  final String emoji;
  final String description;
  final int startingPrice;
  final String duration;
  final double rating;
  final int reviewCount;
  final String category;
  final bool popular;
  /// Sanitised icon key returned by the DB (e.g. "cleaning", "vehicle", "tech").
  /// Whitespace and newlines are stripped so malformed DB values don't break icon lookup.
  final String iconName;

  Service({
    required this.id,
    required this.name,
    required this.emoji,
    required this.description,
    required this.startingPrice,
    required this.duration,
    required this.rating,
    required this.reviewCount,
    required this.category,
    this.popular = false,
    this.iconName = '',
  });

  factory Service.fromSupabase(Map<String, dynamic> row) {
    // Sanitise icon_name: strip ALL whitespace / newlines that may come from DB.
    final rawIcon = row['icon_name']?.toString() ?? '';
    final cleanIcon = rawIcon.replaceAll(RegExp(r'\s+'), '').toLowerCase();
    return Service(
      id: row['id']?.toString() ?? '',
      name: (row['name'] ?? '').toString().trim(),
      emoji: '🔧',
      description: (row['subtitle'] ?? '').toString().trim(),
      startingPrice: (row['price'] as num?)?.toInt() ?? 0,
      duration: '1-2 hrs',
      rating: (row['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (row['reviews'] as num?)?.toInt() ?? 0,
      category: (row['category'] ?? 'General').toString().trim(),
      popular: row['tag'] == 'Popular',
      iconName: cleanIcon,
    );
  }
}

class Booking {
  final String id;
  final String serviceName;
  final String workerName;
  final double workerRating;
  final String date;
  final String time;
  final String status;
  final int price;
  final String address;

  const Booking({
    required this.id,
    required this.serviceName,
    required this.workerName,
    required this.workerRating,
    required this.date,
    required this.time,
    required this.status,
    required this.price,
    required this.address,
  });
}

class WorkerJob {
  final String id;
  final String customerName;
  final String service;
  final String address;
  final String time;
  final int price;
  final String status;
  final String distance;

  const WorkerJob({
    required this.id,
    required this.customerName,
    required this.service,
    required this.address,
    required this.time,
    required this.price,
    required this.status,
    required this.distance,
  });
}

final List<Service> kServices = [
  Service(id: 'bathroom-cleaning', name: 'Bathroom Cleaning', emoji: '🚿', description: 'Deep clean and sanitize your bathroom — tiles, commode, basin, mirror, and floors.', startingPrice: 299, duration: '1-2 hrs', rating: 4.8, reviewCount: 2340, category: 'Cleaning', popular: true, iconName: 'cleaning'),
  Service(id: 'utensil-cleaning', name: 'Utensil Cleaning', emoji: '🫙', description: 'Thorough cleaning of all utensils, vessels, and kitchen tools.', startingPrice: 199, duration: '1-1.5 hrs', rating: 4.7, reviewCount: 1820, category: 'Cleaning', iconName: 'cleaning'),
  Service(id: 'deep-cleaning', name: 'Deep Clean', emoji: '🧹', description: 'Full-home deep cleaning including walls, ceilings, fans, fixtures, and floors.', startingPrice: 499, duration: '4-6 hrs', rating: 4.9, reviewCount: 4120, category: 'Cleaning', popular: true, iconName: 'cleaning'),
  Service(id: 'laundry', name: 'Laundry Help', emoji: '👕', description: 'Washing, drying, and folding of clothes. Pick up and delivery available.', startingPrice: 249, duration: '2-3 hrs', rating: 4.6, reviewCount: 987, category: 'Laundry', iconName: 'laundry'),
  Service(id: 'maid-services', name: 'Maid Services', emoji: '🧺', description: 'Regular daily or weekly home cleaning and maintenance by trusted professionals.', startingPrice: 499, duration: '2-4 hrs', rating: 4.8, reviewCount: 5630, category: 'Cleaning', popular: true, iconName: 'cleaning'),
  Service(id: 'ac-repair', name: 'AC Repair', emoji: '❄️', description: 'AC servicing, gas refilling, cleaning, and repair by certified technicians.', startingPrice: 499, duration: '1-2 hrs', rating: 4.7, reviewCount: 3210, category: 'AC Repair', iconName: 'ac'),
  Service(id: 'electrician', name: 'Electrician', emoji: '⚡', description: 'Wiring, switch repairs, fan installation, and all electrical work.', startingPrice: 299, duration: '1-3 hrs', rating: 4.8, reviewCount: 2890, category: 'Repairs', iconName: 'repair'),
  Service(id: 'plumbing', name: 'Plumbing', emoji: '🔧', description: 'Pipe repairs, tap fitting, blockage clearing, and all plumbing needs.', startingPrice: 349, duration: '1-2 hrs', rating: 4.7, reviewCount: 2150, category: 'Repairs', iconName: 'repair'),
  Service(id: 'kitchen-cleaning', name: 'Kitchen Cleaning', emoji: '🍳', description: 'Deep clean of kitchen surfaces, chimney, stove, sink, tiles, and shelves.', startingPrice: 399, duration: '1.5-3 hrs', rating: 4.8, reviewCount: 1760, category: 'Cleaning', popular: true, iconName: 'cleaning'),
  Service(id: 'pest-control', name: 'Pest Control', emoji: '🪳', description: 'Safe and effective pest control for cockroaches, ants, and mosquitoes.', startingPrice: 699, duration: '2-3 hrs', rating: 4.6, reviewCount: 840, category: 'Pest Control', iconName: 'pest'),
  Service(id: 'salon-at-home', name: 'Salon at Home', emoji: '💇', description: 'Haircut, grooming, and beauty services delivered at your doorstep.', startingPrice: 349, duration: '1-2 hrs', rating: 4.7, reviewCount: 1210, category: 'Beauty', iconName: 'beauty'),
  // Tech Services
  Service(id: 'laptop-repair', name: 'Laptop Repair', emoji: '💻', description: 'Expert repair for all laptop brands — screen, battery, keyboard, and hardware issues.', startingPrice: 499, duration: '1-3 hrs', rating: 4.7, reviewCount: 1340, category: 'Tech Services', iconName: 'tech'),
  Service(id: 'desktop-repair', name: 'Desktop Repair', emoji: '🖥️', description: 'Full desktop PC diagnostics and repair — hardware, software, and OS issues.', startingPrice: 399, duration: '1-2 hrs', rating: 4.6, reviewCount: 870, category: 'Tech Services', iconName: 'tech'),
  Service(id: 'wifi-setup', name: 'WiFi Setup', emoji: '📶', description: 'Home and office WiFi installation, router setup, and network troubleshooting.', startingPrice: 299, duration: '45-90 min', rating: 4.8, reviewCount: 1120, category: 'Tech Services', popular: true, iconName: 'tech'),
  Service(id: 'printer-setup', name: 'Printer Setup', emoji: '🖨️', description: 'Printer installation, driver setup, and wireless printing configuration.', startingPrice: 249, duration: '30-60 min', rating: 4.5, reviewCount: 560, category: 'Tech Services', iconName: 'tech'),
  // Vehicle Services
  Service(id: 'bike-service', name: 'Bike Service', emoji: '🏍️', description: 'Complete two-wheeler servicing including engine oil change, chain lubrication, and tune-up.', startingPrice: 399, duration: '2-3 hrs', rating: 4.7, reviewCount: 2100, category: 'Vehicle Services', popular: true, iconName: 'vehicle'),
  Service(id: 'bike-washing', name: 'Bike Washing', emoji: '🚿', description: 'Thorough bike wash and detailing at your doorstep — no need to visit a service centre.', startingPrice: 149, duration: '30-45 min', rating: 4.6, reviewCount: 980, category: 'Vehicle Services', iconName: 'vehicle'),
  Service(id: 'emergency-breakdown', name: 'Emergency Breakdown', emoji: '🚨', description: 'On-road emergency assistance for bike and car breakdowns — fast response anywhere in the city.', startingPrice: 599, duration: 'ASAP', rating: 4.9, reviewCount: 430, category: 'Vehicle Services', popular: true, iconName: 'vehicle'),
];

const List<String> kCategories = [
  'All',
  'Cleaning',
  'Laundry',
  'Repairs',
  'AC Repair',
  'Tech Services',
  'Vehicle Services',
  'Pest Control',
  'Beauty',
];

final List<Booking> kMockBookings = [
  const Booking(id: 'b1', serviceName: 'Deep Cleaning', workerName: 'Raju Kumar', workerRating: 4.9, date: '25 May 2026', time: '10:00 AM', status: 'upcoming', price: 999, address: 'Koramangala, Bangalore'),
  const Booking(id: 'b2', serviceName: 'AC Repair', workerName: 'Suresh Reddy', workerRating: 4.8, date: '20 May 2026', time: '2:00 PM', status: 'completed', price: 499, address: 'Koramangala, Bangalore'),
  const Booking(id: 'b3', serviceName: 'Bathroom Cleaning', workerName: 'Meena Devi', workerRating: 4.7, date: '15 May 2026', time: '9:00 AM', status: 'completed', price: 299, address: 'Koramangala, Bangalore'),
];

final List<WorkerJob> kMockWorkerJobs = [
  const WorkerJob(id: 'j1', customerName: 'Priya Sharma', service: 'Deep Cleaning', address: 'Koramangala, Bangalore', time: '10:00 AM - 2:00 PM', price: 999, status: 'new', distance: '1.2 km'),
  const WorkerJob(id: 'j2', customerName: 'Anil Gupta', service: 'AC Repair', address: 'Indiranagar, Bangalore', time: '3:00 PM - 5:00 PM', price: 499, status: 'new', distance: '2.8 km'),
  const WorkerJob(id: 'j3', customerName: 'Sunita Rao', service: 'Bathroom Cleaning', address: 'HSR Layout, Bangalore', time: '11:00 AM - 1:00 PM', price: 299, status: 'active', distance: '0.8 km'),
];

Map<String, String> kServiceCardColors = {
  'bathroom-cleaning': 'cleaning',
  'utensil-cleaning': 'maid',
  'deep-cleaning': 'cleaning',
  'laundry': 'laundry',
  'maid-services': 'maid',
  'ac-repair': 'plumbing',
  'electrician': 'electrician',
  'plumbing': 'plumbing',
  'kitchen-cleaning': 'kitchen',
  'pest-control': 'cleaning',
  'salon-at-home': 'maid',
};

Map<String, Map<String, String>> kBadges = {
  'deep-cleaning': {'label': 'HOT', 'color': 'red'},
  'electrician': {'label': 'NEW', 'color': 'blue'},
  'maid-services': {'label': 'HOT', 'color': 'red'},
  'kitchen-cleaning': {'label': 'NEW', 'color': 'blue'},
};
