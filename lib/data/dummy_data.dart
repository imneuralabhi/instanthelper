import 'package:flutter/material.dart';

class ServiceModel {
  final String id;
  final String name;
  final String category;
  final String description;
  final String duration;
  final double price;
  final double rating;
  final int reviewCount;
  final bool isPopular;
  final IconData icon;
  const ServiceModel({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.duration,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.isPopular,
    required this.icon,
  });
}

class PromoModel {
  final String title;
  final String subtitle;
  final String code;
  final Color color;
  final IconData icon;
  const PromoModel({
    required this.title,
    required this.subtitle,
    required this.code,
    required this.color,
    required this.icon,
  });
}

class BookingModel {
  final String id;
  final String serviceName;
  final String category;
  final String date;
  final String time;
  final String status;
  final double price;
  final IconData icon;
  const BookingModel({
    required this.id,
    required this.serviceName,
    required this.category,
    required this.date,
    required this.time,
    required this.status,
    required this.price,
    required this.icon,
  });
}

class AddressModel {
  final String label;
  final String fullAddress;
  const AddressModel({required this.label, required this.fullAddress});
}

class TransactionModel {
  final String amount;
  final String description;
  final String date;
  final Color color;
  final bool isCredit;
  const TransactionModel({
    required this.amount,
    required this.description,
    required this.date,
    required this.color,
    required this.isCredit,
  });
}

class NotificationModel {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;
  final String time;
  const NotificationModel({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
    required this.time,
  });
}

class UserModel {
  final String name;
  final String phone;
  final String email;
  final double wallet;
  final String referralCode;
  final String initials;
  const UserModel({
    required this.name,
    required this.phone,
    required this.email,
    required this.wallet,
    required this.referralCode,
    required this.initials,
  });
}

const kUser = UserModel(
  name: 'Rahul Sharma',
  phone: '+91 98765 43210',
  email: 'rahul@email.com',
  wallet: 350.0,
  referralCode: 'RAHUL50',
  initials: 'RS',
);

final List<PromoModel> kPromos = [
  const PromoModel(
    title: '15% OFF',
    subtitle: 'On your first booking',
    code: 'PRONTO15',
    color: Color(0xFFE8470A),
    icon: Icons.cleaning_services,
  ),
  const PromoModel(
    title: 'FREE AC Check',
    subtitle: 'Book AC service today',
    code: 'FREEAC',
    color: Color(0xFF2563EB),
    icon: Icons.ac_unit,
  ),
  const PromoModel(
    title: '₹100 Cashback',
    subtitle: 'On wallet recharge ₹500+',
    code: 'WALLET100',
    color: Color(0xFF7C3AED),
    icon: Icons.account_balance_wallet,
  ),
  const PromoModel(
    title: 'Refer & Earn',
    subtitle: 'Get ₹50 per referral',
    code: 'REFER50',
    color: Color(0xFF059669),
    icon: Icons.card_giftcard,
  ),
];

final List<ServiceModel> kServices = [
  const ServiceModel(
    id: 'c1',
    name: 'Home Deep Clean',
    category: 'Cleaning',
    description:
        'Complete deep cleaning of your home by trained professionals. Includes all rooms, kitchen, and bathrooms.',
    duration: '3-5 hrs',
    price: 299,
    rating: 4.8,
    reviewCount: 2100,
    isPopular: true,
    icon: Icons.cleaning_services,
  ),
  const ServiceModel(
    id: 'c2',
    name: 'Sofa Cleaning',
    category: 'Cleaning',
    description:
        'Professional sofa and upholstery cleaning using safe, effective products.',
    duration: '1-2 hrs',
    price: 499,
    rating: 4.7,
    reviewCount: 980,
    isPopular: false,
    icon: Icons.weekend,
  ),
  const ServiceModel(
    id: 'c3',
    name: 'Kitchen Deep Clean',
    category: 'Cleaning',
    description:
        'Thorough kitchen cleaning including chimney, hob, tiles, and all surfaces.',
    duration: '2-3 hrs',
    price: 399,
    rating: 4.6,
    reviewCount: 1540,
    isPopular: true,
    icon: Icons.kitchen,
  ),
  const ServiceModel(
    id: 'c4',
    name: 'Bathroom Cleaning',
    category: 'Cleaning',
    description: 'Complete bathroom sanitization and cleaning service.',
    duration: '1-2 hrs',
    price: 249,
    rating: 4.5,
    reviewCount: 760,
    isPopular: false,
    icon: Icons.bathtub,
  ),
  const ServiceModel(
    id: 'c5',
    name: 'Full Home Clean',
    category: 'Cleaning',
    description:
        'End-to-end home cleaning including all rooms, kitchen, and bathrooms.',
    duration: '5-7 hrs',
    price: 799,
    rating: 4.9,
    reviewCount: 3200,
    isPopular: true,
    icon: Icons.home,
  ),
  const ServiceModel(
    id: 'l1',
    name: 'Wash & Fold',
    category: 'Laundry',
    description:
        'Professional washing and folding of all your clothes, delivered fresh.',
    duration: '24 hrs',
    price: 199,
    rating: 4.7,
    reviewCount: 1800,
    isPopular: true,
    icon: Icons.local_laundry_service,
  ),
  const ServiceModel(
    id: 'l2',
    name: 'Dry Cleaning',
    category: 'Laundry',
    description: 'Expert dry cleaning for delicate fabrics and formal wear.',
    duration: '48 hrs',
    price: 349,
    rating: 4.6,
    reviewCount: 920,
    isPopular: false,
    icon: Icons.dry_cleaning,
  ),
  const ServiceModel(
    id: 'l3',
    name: 'Steam Iron',
    category: 'Laundry',
    description: 'Professional steam ironing for wrinkle-free, crisp clothes.',
    duration: '12 hrs',
    price: 149,
    rating: 4.5,
    reviewCount: 640,
    isPopular: false,
    icon: Icons.iron,
  ),
  const ServiceModel(
    id: 'l4',
    name: 'Curtain Wash',
    category: 'Laundry',
    description: 'Thorough washing and drying of all curtains and drapes.',
    duration: '48 hrs',
    price: 299,
    rating: 4.4,
    reviewCount: 380,
    isPopular: false,
    icon: Icons.curtains,
  ),
  const ServiceModel(
    id: 'l5',
    name: 'Shoe Cleaning',
    category: 'Laundry',
    description: 'Deep cleaning and conditioning of all shoe types.',
    duration: '24 hrs',
    price: 99,
    rating: 4.8,
    reviewCount: 1100,
    isPopular: true,
    icon: Icons.sports_handball,
  ),
  const ServiceModel(
    id: 'a1',
    name: 'AC Service',
    category: 'AC Repair',
    description:
        'Complete AC servicing including cleaning, filter wash, and performance check.',
    duration: '1-2 hrs',
    price: 499,
    rating: 4.9,
    reviewCount: 4500,
    isPopular: true,
    icon: Icons.ac_unit,
  ),
  const ServiceModel(
    id: 'a2',
    name: 'Gas Refill',
    category: 'AC Repair',
    description:
        'AC gas (refrigerant) refilling by certified technicians.',
    duration: '1-2 hrs',
    price: 899,
    rating: 4.7,
    reviewCount: 2100,
    isPopular: false,
    icon: Icons.gas_meter,
  ),
  const ServiceModel(
    id: 'a3',
    name: 'AC Installation',
    category: 'AC Repair',
    description:
        'Professional AC installation including bracket fitting and piping.',
    duration: '2-3 hrs',
    price: 1499,
    rating: 4.8,
    reviewCount: 1600,
    isPopular: true,
    icon: Icons.handyman,
  ),
  const ServiceModel(
    id: 'a4',
    name: 'AC Uninstallation',
    category: 'AC Repair',
    description: 'Safe AC removal and packaging for shifting or servicing.',
    duration: '1-2 hrs',
    price: 599,
    rating: 4.6,
    reviewCount: 780,
    isPopular: false,
    icon: Icons.construction,
  ),
  const ServiceModel(
    id: 'a5',
    name: 'AC Deep Clean',
    category: 'AC Repair',
    description:
        'Jet wash deep cleaning of AC unit for better cooling and air quality.',
    duration: '2-3 hrs',
    price: 699,
    rating: 4.7,
    reviewCount: 990,
    isPopular: false,
    icon: Icons.water_drop,
  ),
  const ServiceModel(
    id: 'r1',
    name: 'Plumbing Fix',
    category: 'Repairs',
    description:
        'Expert plumbing repairs including leaks, pipes, taps, and drainage.',
    duration: '1-2 hrs',
    price: 199,
    rating: 4.6,
    reviewCount: 2800,
    isPopular: true,
    icon: Icons.plumbing,
  ),
  const ServiceModel(
    id: 'r2',
    name: 'Electrical Fix',
    category: 'Repairs',
    description:
        'Certified electricians for wiring, switches, MCB, and fan repairs.',
    duration: '1-2 hrs',
    price: 299,
    rating: 4.7,
    reviewCount: 2100,
    isPopular: true,
    icon: Icons.electrical_services,
  ),
  const ServiceModel(
    id: 'r3',
    name: 'Carpentry',
    category: 'Repairs',
    description:
        'Skilled carpenters for furniture repair, door fixes, and woodwork.',
    duration: '2-4 hrs',
    price: 399,
    rating: 4.5,
    reviewCount: 980,
    isPopular: false,
    icon: Icons.carpenter,
  ),
  const ServiceModel(
    id: 'r4',
    name: 'Appliance Repair',
    category: 'Repairs',
    description:
        'Repair of home appliances including washing machine, fridge, microwave.',
    duration: '1-3 hrs',
    price: 349,
    rating: 4.6,
    reviewCount: 1200,
    isPopular: false,
    icon: Icons.settings,
  ),
  const ServiceModel(
    id: 'r5',
    name: 'Lock & Key',
    category: 'Repairs',
    description: 'Lock installation, key duplication, and door lock repair.',
    duration: '30-60 min',
    price: 149,
    rating: 4.4,
    reviewCount: 560,
    isPopular: false,
    icon: Icons.lock,
  ),
  const ServiceModel(
    id: 'p1',
    name: 'Single Wall Paint',
    category: 'Painting',
    description:
        'Professional painting of a single wall with premium emulsion paint.',
    duration: '3-4 hrs',
    price: 999,
    rating: 4.7,
    reviewCount: 680,
    isPopular: false,
    icon: Icons.format_paint,
  ),
  const ServiceModel(
    id: 'p2',
    name: 'Single Room Paint',
    category: 'Painting',
    description:
        'Complete room painting including walls and ceiling with 2 coats.',
    duration: '1-2 days',
    price: 2999,
    rating: 4.8,
    reviewCount: 1400,
    isPopular: true,
    icon: Icons.house,
  ),
  const ServiceModel(
    id: 'p3',
    name: 'Full Home Paint',
    category: 'Painting',
    description:
        'End-to-end home painting with premium materials and experienced painters.',
    duration: '3-7 days',
    price: 8999,
    rating: 4.9,
    reviewCount: 890,
    isPopular: true,
    icon: Icons.home_work,
  ),
  const ServiceModel(
    id: 'p4',
    name: 'Door Painting',
    category: 'Painting',
    description: 'Professional painting and polishing of wooden or metal doors.',
    duration: '2-3 hrs',
    price: 799,
    rating: 4.5,
    reviewCount: 420,
    isPopular: false,
    icon: Icons.door_front_door,
  ),
  const ServiceModel(
    id: 'p5',
    name: 'Exterior Paint',
    category: 'Painting',
    description:
        'Weather-proof exterior painting for buildings and compounds.',
    duration: '3-5 days',
    price: 12999,
    rating: 4.8,
    reviewCount: 310,
    isPopular: false,
    icon: Icons.villa,
  ),
];

final List<BookingModel> kBookings = [
  const BookingModel(
    id: 'BK001',
    serviceName: 'Home Deep Clean',
    category: 'Cleaning',
    date: '12 May 2025',
    time: '10:00 AM',
    status: 'Completed',
    price: 299,
    icon: Icons.cleaning_services,
  ),
  const BookingModel(
    id: 'BK002',
    serviceName: 'AC Service',
    category: 'AC Repair',
    date: '30 May 2025',
    time: '2:00 PM',
    status: 'Upcoming',
    price: 499,
    icon: Icons.ac_unit,
  ),
  const BookingModel(
    id: 'BK003',
    serviceName: 'Plumbing Fix',
    category: 'Repairs',
    date: '2 Jun 2025',
    time: '11:00 AM',
    status: 'Upcoming',
    price: 199,
    icon: Icons.plumbing,
  ),
  const BookingModel(
    id: 'BK004',
    serviceName: 'Sofa Cleaning',
    category: 'Cleaning',
    date: '3 May 2025',
    time: '4:00 PM',
    status: 'Cancelled',
    price: 499,
    icon: Icons.weekend,
  ),
  const BookingModel(
    id: 'BK005',
    serviceName: 'Steam Iron',
    category: 'Laundry',
    date: '1 May 2025',
    time: '9:00 AM',
    status: 'Completed',
    price: 149,
    icon: Icons.iron,
  ),
];

final List<AddressModel> kAddresses = [
  const AddressModel(
    label: 'Home',
    fullAddress: 'B-42, Sector 15, Noida, UP 201301',
  ),
  const AddressModel(
    label: 'Work',
    fullAddress: 'Tower A, Cyber City, Gurugram, HR 122002',
  ),
  const AddressModel(
    label: 'Other',
    fullAddress: '12, MG Road, Bangalore, KA 560001',
  ),
];

Map<String, List<String>> kServiceIncludes = {
  'Cleaning': [
    'Dusting all surfaces & furniture',
    'Mopping all floors',
    'Cleaning fans & light fixtures',
    'Bathroom & toilet sanitization'
  ],
  'Laundry': [
    'Pick up from your door',
    'Machine wash with premium detergent',
    'Proper drying & folding',
    'Delivery within promised time'
  ],
  'AC Repair': [
    'Filter cleaning & washing',
    'Coil inspection & cleaning',
    'Gas pressure check',
    'Performance & cooling test'
  ],
  'Repairs': [
    'Inspection & diagnosis',
    'Repair with quality parts',
    'Testing after repair',
    '30-day service warranty'
  ],
  'Painting': [
    'Surface preparation & putty',
    '2 coats of premium paint',
    'Masking & floor protection',
    'Clean-up after completion'
  ],
};

const List<String> kCouponCodes = ['PRONTO15', 'FREEAC', 'WALLET100', 'REFER50'];

final List<TransactionModel> kTransactions = [
  const TransactionModel(
    amount: '₹100',
    description: 'Cashback - WALLET100',
    date: '10 May',
    color: Color(0xFF22C55E),
    isCredit: true,
  ),
  const TransactionModel(
    amount: '₹299',
    description: 'Home Deep Clean',
    date: '12 May',
    color: Color(0xFFEF4444),
    isCredit: false,
  ),
  const TransactionModel(
    amount: '₹50',
    description: 'Referral Bonus',
    date: '8 May',
    color: Color(0xFF22C55E),
    isCredit: true,
  ),
  const TransactionModel(
    amount: '₹149',
    description: 'Steam Iron',
    date: '1 May',
    color: Color(0xFFEF4444),
    isCredit: false,
  ),
  const TransactionModel(
    amount: '₹200',
    description: 'Added to Wallet',
    date: '28 Apr',
    color: Color(0xFF22C55E),
    isCredit: true,
  ),
];

final List<NotificationModel> kNotifications = [
  const NotificationModel(
    icon: Icons.check_circle,
    iconColor: Color(0xFF22C55E),
    title: 'Booking Confirmed',
    body: 'Your AC Service on 30 May is confirmed',
    time: '2 hrs ago',
  ),
  const NotificationModel(
    icon: Icons.local_offer,
    iconColor: Color(0xFFE8470A),
    title: 'Special Offer!',
    body: 'Get 20% off on your next cleaning booking',
    time: '1 day ago',
  ),
  const NotificationModel(
    icon: Icons.person,
    iconColor: Color(0xFF2563EB),
    title: 'Pro Assigned',
    body: 'Rajesh Kumar will service your home',
    time: '2 days ago',
  ),
  const NotificationModel(
    icon: Icons.star,
    iconColor: Color(0xFFFBBF24),
    title: 'Rate Your Service',
    body: 'How was your Home Deep Clean?',
    time: '5 days ago',
  ),
  const NotificationModel(
    icon: Icons.account_balance_wallet,
    iconColor: Color(0xFF7C3AED),
    title: 'Wallet Credited',
    body: '₹100 cashback added to your wallet',
    time: '1 week ago',
  ),
];

final List<String> kQuickCategories = [
  'Cleaning',
  'Laundry',
  'AC Repair',
  'Repairs',
  'Painting',
  'Plumbing',
  'Carpentry',
  'Pest Control',
];

final List<String> kFilterChips = [
  'All',
  'Cleaning',
  'Laundry',
  'AC Repair',
  'Repairs',
  'Painting',
];