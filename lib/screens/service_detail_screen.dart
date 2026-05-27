import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dummy_data.dart';
import '../models/service_package_model.dart';
import '../providers/booking_flow_provider.dart';
import '../widgets/scale_on_press.dart';
import 'booking_confirm_screen.dart';

class ServiceDetailScreen extends ConsumerStatefulWidget {
  final ServiceModel service;

  const ServiceDetailScreen({super.key, required this.service});

  @override
  ConsumerState<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends ConsumerState<ServiceDetailScreen> {
  String? _selectedDate;
  String? _selectedTime;
  late final List<String> _dates;
  final List<String> _times = ['9:00 AM', '11:00 AM', '2:00 PM', '4:00 PM', '6:00 PM'];

  @override
  void initState() {
    super.initState();
    _dates = _generateNext5Days();
    _selectedDate = _dates.first;
    _selectedTime = _times[1];
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(bookingFlowProvider.notifier).startService(widget.service);
    });
  }

  List<String> _generateNext5Days() {
    final now = DateTime.now();
    final dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final days = <String>[];
    for (int i = 0; i < 5; i++) {
      final date = now.add(Duration(days: i));
      days.add('${dayNames[date.weekday - 1]} ${date.day} ${months[date.month - 1]}');
    }
    return days;
  }

  @override
  Widget build(BuildContext context) {
    final service = widget.service;
    final booking = ref.watch(bookingFlowProvider);
    final includes = kServiceIncludes[service.category] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1C),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(service.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: booking.bannerImageUrl ?? 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=1200',
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFE8470A), Color(0xFFB83A08)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFFE8470A), Color(0xFFB83A08)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                  Container(color: const Color(0xFF1C1C1C).withOpacity(0.25)),
                  Center(
                    child: Hero(
                      tag: 'service_icon_${service.id}',
                      child: Icon(service.icon, color: Colors.white, size: 80),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Color(0xFFFBBF24), size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${service.rating} • ${booking.bookingCountLabel}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCard([
                    Text(
                      service.name,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Color(0xFFFBBF24), size: 18),
                        const SizedBox(width: 4),
                        Text(
                          '${service.rating} (${service.reviewCount} reviews)',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.access_time, size: 16, color: Colors.grey.shade600),
                        const SizedBox(width: 4),
                        Text(service.duration, style: TextStyle(color: Colors.grey.shade600)),
                        if (service.isPopular) ...[
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF22C55E).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Popular',
                              style: TextStyle(
                                color: Color(0xFF22C55E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Divider(height: 24),
                    Text('Starting at', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(
                      '₹${service.price.toInt()}',
                      style: const TextStyle(
                        color: Color(0xFFE8470A),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      service.description,
                      style: TextStyle(color: Colors.grey.shade700, height: 1.5),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildCard([
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Choose Package',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                        ),
                        Text(
                          booking.selectedPackage?.badge ?? 'Recommended',
                          style: const TextStyle(
                            color: Color(0xFFE8470A),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...booking.packages.map((pkg) => _buildPackageCard(pkg, booking.selectedPackage?.id == pkg.id)),
                  ]),
                  const SizedBox(height: 16),
                  _buildCard([
                    ExpansionTile(
                      tilePadding: EdgeInsets.zero,
                      childrenPadding: const EdgeInsets.only(top: 12),
                      title: const Text(
                        'Optional Add-ons',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                      ),
                      subtitle: const Text(
                        'Expand to add quick extras',
                        style: TextStyle(fontSize: 11, fontFamily: 'Poppins'),
                      ),
                      children: booking.addons
                          .map((addon) => _buildAddonRow(addon, booking.addonQuantities[addon.id] ?? 0))
                          .toList(),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildCard([
                    const Text("What's Included", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...includes.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 18),
                            const SizedBox(width: 10),
                            Expanded(child: Text(item)),
                          ],
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildCard([
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Select Date',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF22C55E).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.bolt, size: 12, color: Color(0xFF22C55E)),
                              SizedBox(width: 2),
                              Text(
                                'Fastest booking',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF22C55E),
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 95,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _dates.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final dateStr = _dates[index];
                          final isSelected = _selectedDate == dateStr;
                          final parts = dateStr.split(' ');
                          final dayName = parts[0];
                          final dayNum = parts[1];
                          final monthName = parts[2];
                          return ScaleOnPress(
                            onTap: () => setState(() => _selectedDate = dateStr),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 82,
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    color: isSelected ? const Color(0xFFE8470A) : Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSelected ? const Color(0xFFE8470A) : Colors.black.withOpacity(0.06),
                                      width: 1.5,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: const Color(0xFFE8470A).withOpacity(0.2),
                                              blurRadius: 8,
                                              offset: const Offset(0, 4),
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        dayName.toUpperCase(),
                                        style: TextStyle(
                                          color: isSelected ? Colors.white.withOpacity(0.7) : Colors.grey.shade500,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        dayNum,
                                        style: TextStyle(
                                          color: isSelected ? Colors.white : Colors.black,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          height: 1,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        monthName,
                                        style: TextStyle(
                                          color: isSelected ? Colors.white.withOpacity(0.9) : Colors.black87,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (index == 0)
                                  Positioned(
                                    top: -6,
                                    left: 6,
                                    right: 6,
                                    child: Center(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: isSelected ? const Color(0xFF1C1C1C) : const Color(0xFFE8470A),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Text(
                                          'EARLIEST',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 7,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 0.5,
                                            fontFamily: 'Poppins',
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildCard([
                    const Text(
                      'Select Time Slot',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 55,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _times.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final time = _times[index];
                          final isSelected = _selectedTime == time;
                          final isRecommended = time == '11:00 AM' || time == '2:00 PM';
                          final timeIcon = time.contains('9:00') || time.contains('11:00')
                              ? Icons.light_mode_outlined
                              : time.contains('4:00')
                                  ? Icons.wb_twilight
                                  : Icons.nightlight_outlined;
                          return ScaleOnPress(
                            onTap: () => setState(() => _selectedTime = time),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected ? const Color(0xFFE8470A) : Colors.white,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isSelected ? const Color(0xFFE8470A) : Colors.black.withOpacity(0.06),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(timeIcon, size: 16, color: isSelected ? Colors.white : const Color(0xFFE8470A)),
                                      const SizedBox(width: 8),
                                      Text(
                                        time,
                                        style: TextStyle(
                                          color: isSelected ? Colors.white : Colors.black,
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                          fontSize: 13,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (isRecommended)
                                  Positioned(
                                    top: -6,
                                    left: 10,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: isSelected ? const Color(0xFF1C1C1C) : const Color(0xFF22C55E),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Text(
                                        'RECOMMENDED',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 7,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 0.3,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildCard([
                    const Text(
                      'What to Expect',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    _buildStep('Pro Assigned', 'Rajesh Kumar will be assigned', 0),
                    _buildStep('Pro on the Way', 'Track your professional', 1),
                    _buildStep('Pro Arrives', 'Service begins at your home', 2),
                    _buildStep('Service Done', 'Enjoy the clean results', 3),
                  ]),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  Text(
                    '₹${booking.subtotal.toInt()}',
                    style: const TextStyle(
                      color: Color(0xFFE8470A),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ScaleOnPress(
                  onTap: () {
                    if (_selectedDate == null || _selectedTime == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select date and time')),
                      );
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookingConfirmScreen(
                          service: service,
                          date: _selectedDate!,
                          time: _selectedTime!,
                        ),
                      ),
                    );
                  },
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Book Now →',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.04), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildStep(String title, String subtitle, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFFE8470A).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Color(0xFFE8470A),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              Text(
                subtitle,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPackageCard(ServicePackageOption pkg, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ScaleOnPress(
        onTap: () => ref.read(bookingFlowProvider.notifier).selectPackage(pkg.id),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFFF3EE) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? const Color(0xFFE8470A) : Colors.black.withOpacity(0.05),
              width: isSelected ? 1.8 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8470A).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(pkg.icon, color: const Color(0xFFE8470A), size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            pkg.title,
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: pkg.recommended ? const Color(0xFF22C55E).withOpacity(0.12) : const Color(0xFFE8470A).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            isSelected ? 'Selected' : pkg.badge,
                            style: TextStyle(
                              color: pkg.recommended ? const Color(0xFF16A34A) : const Color(0xFFE8470A),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      pkg.description,
                      style: TextStyle(color: Colors.grey.shade700, fontSize: 12, height: 1.35, fontFamily: 'Poppins'),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: pkg.features
                          .take(3)
                          .map(
                            (feature) => Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(color: Colors.black.withOpacity(0.05)),
                              ),
                              child: Text(
                                feature,
                                style: TextStyle(color: Colors.grey.shade700, fontSize: 10, fontFamily: 'Poppins'),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '₹${pkg.price.toInt()}',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE8470A), fontFamily: 'Poppins'),
                            ),
                            Text(
                              pkg.duration,
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 11, fontFamily: 'Poppins'),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () => ref.read(bookingFlowProvider.notifier).selectPackage(pkg.id),
                          child: Text(
                            isSelected ? 'Selected' : 'Quick add',
                            style: const TextStyle(color: Color(0xFFE8470A), fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                          ),
                        ),
                      ],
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

  Widget _buildAddonRow(ServiceAddonOption addon, int quantity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(0.05)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              value: quantity > 0,
              onChanged: (_) => ref.read(bookingFlowProvider.notifier).toggleAddon(addon.id),
              activeColor: const Color(0xFFE8470A),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFE8470A).withOpacity(0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(addon.icon, color: const Color(0xFFE8470A), size: 22),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    addon.title,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    addon.description,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 11, fontFamily: 'Poppins'),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${addon.price.toInt()}',
                    style: const TextStyle(color: Color(0xFFE8470A), fontWeight: FontWeight.bold, fontSize: 12, fontFamily: 'Poppins'),
                  ),
                ],
              ),
            ),
            if (quantity == 0)
              TextButton(
                onPressed: () => ref.read(bookingFlowProvider.notifier).setAddonQuantity(addon.id, 1),
                child: const Text('Add'),
              )
            else
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3EE),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: const Color(0xFFE8470A).withOpacity(0.15)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      icon: const Icon(Icons.remove, size: 16),
                      onPressed: () => ref.read(bookingFlowProvider.notifier).setAddonQuantity(addon.id, quantity - 1),
                    ),
                    Text(
                      '$quantity',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      icon: const Icon(Icons.add, size: 16),
                      onPressed: () => ref.read(bookingFlowProvider.notifier).setAddonQuantity(addon.id, quantity + 1),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
