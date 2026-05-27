import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../constants/colors.dart';
import '../../context/app_state.dart';
import '../../data/services.dart';
import '../../components/service_card.dart';
import '../../widgets/shimmer_box.dart';
import 'booking_flow_screen.dart';
import 'bookings_screen.dart';
import 'profile_screen.dart';
import 'referral_screen.dart';
import 'wallet_screen.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  int _currentTab = 0;
  String _selectedCat = 'All';
  final TextEditingController _searchController = TextEditingController();
  String _search = '';
  int _offerIndex = 0;
  final PageController _offerController = PageController();
  Timer? _offerTimer;
  bool _isLoadingServices = true;
  final List<String> _recentSearches = ['AC Repair', 'Bathroom Cleaning', 'Pest Control', 'Salon at Home'];

  List<Service> _services = kServices;
  bool _loading = false;

  Future<void> _loadServices() async {
    setState(() => _loading = true);
    try {
      final client = Supabase.instance.client;
      final rows = await client.from('services').select();
      debugPrint('Supabase services count: ${rows.length}');
      if (rows.isNotEmpty) {
        setState(() {
          _services = (rows as List)
            .map((r) => Service.fromSupabase(r))
            .toList();
        });
      }
    } catch (e) {
      debugPrint('Supabase error: $e');
    }
    setState(() => _loading = false);
  }

  @override
  void initState() {
    super.initState();
    _loadServices();
    _searchController.addListener(() => setState(() => _search = _searchController.text));
    _offerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted) return;
      final next = (_offerIndex + 1) % _offers.length;
      _offerController.animateToPage(next, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => _isLoadingServices = false);
    });
  }

  @override
  void dispose() {
    _offerTimer?.cancel();
    _offerController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Service> get _filtered {
    return _services.where((s) {
      final matchCat = _selectedCat == 'All' || s.category == _selectedCat;
      final matchSearch = s.name.toLowerCase().contains(_search.toLowerCase());
      return matchCat && matchSearch;
    }).toList();
  }

  final List<Map<String, String>> _offers = const [
    {
      'tag': 'New User Offer',
      'title': 'First Service\n100% FREE',
      'subtitle': 'Book now · Expert at doorstep in 30 min',
      'cta': 'Claim Offer →',
    },
    {
      'tag': 'Weekend Deal',
      'title': 'Flat 30% OFF\nHome Cleaning',
      'subtitle': 'Valid till Sunday · Limited slots',
      'cta': 'View Deals →',
    },
    {
      'tag': 'Referral Bonus',
      'title': 'Invite friends\nEarn ₹100',
      'subtitle': 'Share your code · Instant rewards',
      'cta': 'Invite Now →',
    },
  ];

  void _setSearch(String value) {
    _searchController.text = value;
    _searchController.selection = TextSelection.fromPosition(TextPosition(offset: value.length));
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppState>().user;
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 32 - 12) / 3;

    Widget homeTab = _buildHomeTab(user, cardWidth);

    final List<Widget> screens = [homeTab, const BookingsScreen(), const CustomerProfileScreen()];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: screens[_currentTab],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHomeTab(UserProfile user, double cardWidth) {
    return Column(
      children: [
        // Green header
        Container(
          color: AppColors.customerPrimary,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Delivering to', style: TextStyle(fontSize: 11, color: Colors.white70)),
                            const SizedBox(height: 2),
                            Row(children: [
                              Text(user.location, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                              const SizedBox(width: 4),
                              const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 16),
                            ]),
                          ],
                        ),
                      ),
                      _headerIconBtn(
                        child: const Text('🎁', style: TextStyle(fontSize: 16)),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReferralScreen())),
                      ),
                      const SizedBox(width: 8),
                      _headerIconBtn(
                        child: const Icon(Icons.account_balance_wallet_outlined, color: Colors.white, size: 18),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WalletScreen())),
                      ),
                      const SizedBox(width: 8),
                      _headerIconBtn(child: const Icon(Icons.notifications_outlined, color: Colors.white, size: 18)),
                      const SizedBox(width: 8),
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(18)),
                        child: Center(child: Text(
                          user.name.split(' ').map((n) => n[0]).join().substring(0, 2),
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
                        )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(color: AppColors.customerSearchBg, borderRadius: BorderRadius.circular(12)),
                    child: Row(children: [
                      const Icon(Icons.search, color: Colors.white60, size: 16),
                      const SizedBox(width: 10),
                      Expanded(child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                        decoration: const InputDecoration(
                          hintText: 'Search for services...', hintStyle: TextStyle(color: Colors.white60),
                          border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero,
                        ),
                      )),
                      const Icon(Icons.mic_none, color: Colors.white60, size: 18),
                    ]),
                  ),
                ],
              ),
            ),
          ),
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 92),
            children: [
              _buildSearchAssist(),

              // Promo banner
              Container(
                margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                height: 170,
                child: PageView.builder(
                  controller: _offerController,
                  onPageChanged: (i) => setState(() => _offerIndex = i),
                  itemCount: _offers.length,
                  itemBuilder: (_, i) {
                    final offer = _offers[i];
                    return Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: AppColors.customerPrimaryDeep, borderRadius: BorderRadius.circular(18)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: const Color(0x33FFFFFF), borderRadius: BorderRadius.circular(20)),
                            child: Text('✨ ${offer['tag']}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white)),
                          ),
                          const SizedBox(height: 10),
                          Text(offer['title']!, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white, height: 1.2)),
                          const SizedBox(height: 6),
                          Text(offer['subtitle']!, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                            child: Text(offer['cta']!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.customerPrimaryDeep)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_offers.length, (i) {
                  final active = i == _offerIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: active ? 18 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: active ? AppColors.customerPrimary : const Color(0xFFD1D5DB),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),

              // Live status card
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2))]),
                child: Row(
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.9, end: 1.2),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeInOut,
                      builder: (context, scale, child) {
                        return Transform.scale(scale: scale, child: child);
                      },
                      child: Container(
                        width: 12, height: 12,
                        decoration: const BoxDecoration(color: Color(0xFF22c55e), shape: BoxShape.circle),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Professionals available in 15 mins', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.text)),
                          SizedBox(height: 4),
                          Text('Live online status · Fastest arrival', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(10)),
                      child: const Text('View', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.customerPrimaryDark)),
                    ),
                  ],
                ),
              ),

              // Services header
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Services', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.text)),
                  Text('View all →', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.customerPrimary)),
                ]),
              ),

              // Category pills
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: kCategories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final cat = kCategories[i];
                    final active = _selectedCat == cat;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCat = cat),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: active ? AppColors.customerPrimary : const Color(0xFFf3f4f6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(cat, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
                          color: active ? Colors.white : AppColors.textSecondary)),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),

              // 3-col grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _isLoadingServices
                  ? Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(6, (i) => ShimmerBox(width: cardWidth, height: 140)),
                    )
                  : Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _filtered.map((svc) => ServiceCard(
                        service: svc,
                        width: cardWidth,
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => BookingFlowScreen(service: svc)));
                        },
                      )).toList(),
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchAssist() {
    if (_search.isNotEmpty) {
      final suggestions = _filtered.take(5).toList();
      return Container(
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Search suggestions', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.text)),
            const SizedBox(height: 10),
            if (suggestions.isEmpty)
              const Text('No results yet', style: TextStyle(fontSize: 12, color: AppColors.textSecondary))
            else
              ...suggestions.map((s) => GestureDetector(
                onTap: () => _setSearch(s.name),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(children: [
                    const Icon(Icons.search, size: 14, color: AppColors.textSecondary),
                    const SizedBox(width: 8),
                    Expanded(child: Text('${s.name} · ${s.category}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
                    const Icon(Icons.north_west, size: 14, color: AppColors.textTertiary),
                  ]),
                ),
              )),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Recent searches', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _recentSearches.map((r) => GestureDetector(
              onTap: () => _setSearch(r),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(color: const Color(0xFFF3F4F6), borderRadius: BorderRadius.circular(16)),
                child: Text(r, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _headerIconBtn({required Widget child, VoidCallback? onTap}) {
    return Container(
      width: 36, height: 36,
      decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Center(child: child),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_outlined, 'activeIcon': Icons.home, 'label': 'Home'},
      {'icon': Icons.calendar_today_outlined, 'activeIcon': Icons.calendar_today, 'label': 'Bookings'},
      {'icon': Icons.person_outline, 'activeIcon': Icons.person, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = _currentTab == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _currentTab = i),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(active ? items[i]['activeIcon'] as IconData : items[i]['icon'] as IconData,
                      color: active ? AppColors.customerPrimary : AppColors.textTertiary, size: 22),
                    const SizedBox(height: 3),
                    Text(items[i]['label'] as String,
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600,
                        color: active ? AppColors.customerPrimary : AppColors.textTertiary)),
                  ]),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
