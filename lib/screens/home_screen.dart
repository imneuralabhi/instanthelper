import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/dummy_data.dart';
import '../data/services.dart' as supabase_data;
import '../widgets/scale_on_press.dart';
import 'service_detail_screen.dart';
import 'notifications_screen.dart';
import 'wallet_screen.dart';
import 'main_shell.dart';
import '../services/supabase_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';
  String _selectedLocation = 'Select Location';
  int _currentPromoPage = 0;
  late PageController _promoController;
  Timer? _promoTimer;
  List<ServiceModel> _services = kServices;
  bool _isLoadingServices = true;
  /// 'instant' or 'schedule'
  String _selectedBookingMode = 'instant';

  final List<String> _quickCategories = [
    'Cleaning',
    'Laundry',
    'AC Repair',
    'Repairs',
    'Painting',
    'Tech Services',
    'Vehicle Services',
    'Pest Control',
  ];

  @override
  void initState() {
    super.initState();
    _promoController = PageController();
    _startPromoTimer();
    _loadServices();
  }

  Future<void> _loadServices() async {
    try {
      final fetchedServices = await SupabaseService.fetchServices();
      if (!mounted) return;

      setState(() {
        _services = fetchedServices == null || fetchedServices.isEmpty
            ? kServices
            : fetchedServices.map(_toServiceModel).toList();
        _isLoadingServices = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _services = kServices;
        _isLoadingServices = false;
      });
    }
  }

  ServiceModel _toServiceModel(supabase_data.Service service) {
    return ServiceModel(
      id: service.id,
      name: service.name,
      category: service.category,
      description: service.description,
      duration: service.duration,
      price: service.startingPrice.toDouble(),
      rating: service.rating,
      reviewCount: service.reviewCount,
      isPopular: service.popular,
      icon: _iconForService(service),
    );
  }

  IconData _iconForService(supabase_data.Service service) {
    // Primary: use the sanitised icon_name from the DB.
    switch (service.iconName) {
      case 'cleaning':   return Icons.cleaning_services;
      case 'laundry':    return Icons.local_laundry_service;
      case 'ac':         return Icons.ac_unit;
      case 'repair':     return Icons.handyman;
      case 'pest':       return Icons.bug_report;
      case 'beauty':     return Icons.content_cut;
      case 'vehicle':    return Icons.two_wheeler;
      case 'tech':       return Icons.computer;
      case 'painting':   return Icons.format_paint;
      case 'plumbing':   return Icons.plumbing;
    }
    // Fallback: derive icon from category name.
    final cat = service.category.toLowerCase();
    if (cat.contains('laundry'))   return Icons.local_laundry_service;
    if (cat.contains('ac'))        return Icons.ac_unit;
    if (cat.contains('repair'))    return Icons.handyman;
    if (cat.contains('pest'))      return Icons.bug_report;
    if (cat.contains('beauty'))    return Icons.content_cut;
    if (cat.contains('vehicle'))   return Icons.two_wheeler;
    if (cat.contains('tech'))      return Icons.computer;
    if (cat.contains('painting'))  return Icons.format_paint;
    if (cat.contains('cleaning'))  return Icons.cleaning_services;
    return Icons.home_repair_service; // ultimate fallback
  }

  void _startPromoTimer() {
    _promoTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_promoController.hasClients) {
        int nextPage = (_promoController.page!.toInt() + 1) % kPromos.length;
        _promoController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _promoTimer?.cancel();
    _promoController.dispose();
    super.dispose();
  }

  void _showLocationBottomSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Location',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.my_location, color: Color(0xFFE8470A)),
              title: const Text('Current Location'),
              subtitle: const Text('Using GPS'),
              onTap: () {
                setState(() => _selectedLocation = 'Current Location');
                Navigator.pop(context);
              },
            ),
            ...kAddresses.map(
              (addr) => ListTile(
                leading: const Icon(Icons.location_on, color: Color(0xFFE8470A)),
                title: Text(addr.label),
                subtitle: Text(addr.fullAddress),
                onTap: () {
                  setState(() => _selectedLocation = addr.label);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPromoBottomSheet(PromoModel promo) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: promo.color,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    promo.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    promo.subtitle,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Use code:',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                promo.code,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: promo.code));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Code ${promo.code} copied!')),
                );
              },
              child: const Text('Copy Code'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Dismiss'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredServices = _selectedCategory == 'All'
      ? _services
      : _services.where((s) => s.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              _buildSearchBar(),
              _buildPromoBanner(),
              _buildBookingMode(),
              _buildQuickBook(),
              _buildSectionHeader('All Services'),
              _buildFilterChips(),
              _buildServicesList(filteredServices),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      color: const Color(0xFF1C1C1C),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hello there!',
                  style: TextStyle(
                    color: Color(0xFFE8470A),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: _showLocationBottomSheet,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Color(0xFFE8470A),
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            _selectedLocation,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.card_giftcard, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('🎁 No active gifts')),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.notifications, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationsScreen(),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.account_balance_wallet, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WalletScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: () {
          final mainShell = context.findAncestorStateOfType<MainShellState>();
          if (mainShell != null) {
            mainShell.switchToTab(2);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.black.withValues(alpha: 0.04),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.02),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: Colors.grey),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Search Plumbing...',
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3EE),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.mic,
                  color: Color(0xFFE8470A),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _promoController,
            onPageChanged: (index) {
              setState(() {
                _currentPromoPage = index;
              });
            },
            itemCount: kPromos.length,
            itemBuilder: (context, index) {
              final promo = kPromos[index];
              return ScaleOnPress(
                onTap: () => _showPromoBottomSheet(promo),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: promo.color,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            promo.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            promo.subtitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              promo.code,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Positioned(
                        right: -10,
                        bottom: -10,
                        child: Icon(
                          promo.icon,
                          size: 80,
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            kPromos.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: _currentPromoPage == index ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPromoPage == index
                    ? const Color(0xFFE8470A)
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBookingMode() {
    const orange = Color(0xFFE8470A);
    const activeBg = Color(0xFFFFF0EB);

    Widget modeBox({
      required String mode,
      required IconData icon,
      required String title,
      required String subtitle,
    }) {
      final isActive = _selectedBookingMode == mode;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _selectedBookingMode = mode),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: isActive ? activeBg : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isActive ? orange : Colors.grey.shade200,
                width: isActive ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isActive ? orange.withValues(alpha: 0.12) : const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: orange, size: 22),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                          color: isActive ? orange : const Color(0xFF1C1C1C),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          modeBox(
            mode: 'instant',
            icon: Icons.bolt_rounded,
            title: 'Instant Booking',
            subtitle: 'Within 60 mins',
          ),
          const SizedBox(width: 12),
          modeBox(
            mode: 'schedule',
            icon: Icons.calendar_today_rounded,
            title: 'Schedule',
            subtitle: 'Pick date & time',
          ),
        ],
      ),
    );
  }

  Widget _buildQuickBook() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Quick Book'),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: _quickCategories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final category = _quickCategories[index];
              IconData icon;
              switch (category) {
                case 'Cleaning':
                  icon = Icons.cleaning_services;
                  break;
                case 'Laundry':
                  icon = Icons.local_laundry_service;
                  break;
                case 'AC Repair':
                  icon = Icons.ac_unit;
                  break;
                case 'Repairs':
                  icon = Icons.handyman;
                  break;
                case 'Painting':
                  icon = Icons.format_paint;
                  break;
                case 'Tech Services':
                  icon = Icons.computer;
                  break;
                case 'Vehicle Services':
                  icon = Icons.two_wheeler;
                  break;
                case 'Pest Control':
                  icon = Icons.bug_report;
                  break;
                default:
                  icon = Icons.home_repair_service;
              }
              return ScaleOnPress(
                onTap: () {
                  // Map quick-book category to filter chip name
                  final filterMap = {
                    'Cleaning': 'Cleaning',
                    'Laundry': 'Laundry',
                    'AC Repair': 'AC Repair',
                    'Repairs': 'Repairs',
                    'Painting': 'Painting',
                    'Tech Services': 'Tech Services',
                    'Vehicle Services': 'Vehicle Services',
                    'Pest Control': 'Pest Control',
                  };
                  setState(() {
                    _selectedCategory = filterMap[category] ?? 'All';
                  });
                },
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3EE),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(icon, color: const Color(0xFFE8470A), size: 28),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (title == 'Quick Book' || title == 'All Services')
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('See all functionality coming soon!')),
                );
              },
              child: const Text(
                'See all',
                style: TextStyle(color: Color(0xFFE8470A)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final chips = [
      'All',
      'Cleaning',
      'Laundry',
      'AC Repair',
      'Repairs',
      'Tech Services',
      'Vehicle Services',
      'Pest Control',
      'Beauty',
    ];
    return SizedBox(
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final chip = chips[index];
          final isSelected = _selectedCategory == chip;
          return ScaleOnPress(
            onTap: () {
              setState(() {
                _selectedCategory = chip;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFE8470A) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? const Color(0xFFE8470A) : Colors.grey.shade300,
                ),
              ),
              child: Text(
                chip,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey.shade700,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildServicesList(List<ServiceModel> services) {
    if (_isLoadingServices && services.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (services.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text('No services found'),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemCount: services.length,
        itemBuilder: (context, index) {
          final service = services[index];
          return _ServiceCard(
            service: service,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ServiceDetailScreen(service: service),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback onTap;

  const _ServiceCard({required this.service, required this.onTap});

  static const _orange = Color(0xFFE8470A);
  static const _iconBg = Color(0xFFFFF3EE);

  @override
  Widget build(BuildContext context) {
    return ScaleOnPress(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFF0F0F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Icon area ──────────────────────────────────────────────
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  // Background
                  Container(
                    width: double.infinity,
                    color: _iconBg,
                    child: Hero(
                      tag: 'service_icon_${service.id}',
                      child: Icon(
                        service.icon,
                        color: _orange,
                        size: 52,
                      ),
                    ),
                  ),
                  // Rating pill — top-left
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.10),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              color: Color(0xFFFBBF24), size: 11),
                          const SizedBox(width: 2),
                          Text(
                            service.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1C1C1C),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Popular badge — top-right
                  if (service.isPopular)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: _orange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'HOT',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  // Add button — bottom-right, overlapping the seam
                  Positioned(
                    bottom: -1,
                    right: 10,
                    child: GestureDetector(
                      onTap: onTap,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: _orange,
                          borderRadius: BorderRadius.circular(9),
                          boxShadow: [
                            BoxShadow(
                              color: _orange.withValues(alpha: 0.35),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.add,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // ── Text area ──────────────────────────────────────────────
            Expanded(
              flex: 3,
              child: Padding(
                padding:
                    const EdgeInsets.fromLTRB(10, 10, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      service.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        color: Color(0xFF1C1C1C),
                        height: 1.3,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${service.price.toInt()}',
                          style: const TextStyle(
                            color: _orange,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Row(
                            children: [
                              Icon(Icons.access_time,
                                  size: 10,
                                  color: Colors.grey.shade400),
                              const SizedBox(width: 2),
                              Flexible(
                                child: Text(
                                  service.duration,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}