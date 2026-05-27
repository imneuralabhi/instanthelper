import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import '../data/dummy_data.dart';
import '../providers/booking_flow_provider.dart';
import '../widgets/scale_on_press.dart';

class BookingConfirmScreen extends ConsumerStatefulWidget {
  final ServiceModel service;
  final String date;
  final String time;

  const BookingConfirmScreen({
    super.key,
    required this.service,
    required this.date,
    required this.time,
  });

  @override
  ConsumerState<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends ConsumerState<BookingConfirmScreen> {
  String _couponCode = '';
  double _discount = 0;
  String _paymentMethod = 'UPI';
  bool _couponApplied = false;
  final TextEditingController _couponController = TextEditingController();
  int _selectedAddressIndex = 0;

  double get _platformFee => 29;

  double _total(BookingFlowState booking) {
    return booking.subtotal - _discount + _platformFee;
  }

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    final booking = ref.read(bookingFlowProvider);
    final packagePrice = booking.selectedPackage?.price ?? widget.service.price;
    if (code == 'PRONTO15') {
      setState(() {
        _discount = packagePrice * 0.15;
        _couponApplied = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('🎉 15% discount applied!')),
      );
    } else if (kCouponCodes.contains(code)) {
      setState(() {
        _discount = 50;
        _couponApplied = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ Coupon applied! ₹50 off')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ Invalid coupon code')),
      );
    }
  }

  void _confirmBooking() {
    final random = Random();
    final bookingId = 'BK${100 + random.nextInt(900)}';
    showModalBottomSheet(
      isDismissible: false,
      enableDrag: false,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _SuccessSheet(
        bookingId: bookingId,
        date: widget.date,
        time: widget.time,
        onDone: () {
          Navigator.pop(context);
          Navigator.pop(context);
          Navigator.pop(context);
        },
      ),
    );
  }

  Widget _priceRow(String label, String amount, {bool isBold = false, bool isLarge = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isLarge ? 16 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: isLarge ? 20 : 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color ?? (isLarge ? const Color(0xFFE8470A) : null),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookingFlowProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1C),
        title: const Text('Confirm Booking'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCard([
              const Text(
                'Order Summary',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF3EE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      widget.service.icon,
                      color: const Color(0xFFE8470A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.service.name,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        Text(
                          booking.selectedPackage?.title ?? widget.service.category,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                        Text(
                          '${widget.date} • ${widget.time}',
                          style: const TextStyle(color: Color(0xFFE8470A), fontSize: 13),
                        ),
                        if (booking.addonQuantities.isNotEmpty)
                          Text(
                            '${booking.addonQuantities.values.fold<int>(0, (a, b) => a + b)} add-on(s) selected',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              _priceRow('Package Fee', '₹${(booking.selectedPackage?.price ?? widget.service.price).toInt()}'),
              _priceRow('Platform Fee', '₹${_platformFee.toInt()}'),
              if (_couponApplied)
                _priceRow('Discount', '-₹${_discount.toInt()}', color: const Color(0xFF22C55E)),
              const Divider(),
              _priceRow('Total', '₹${_total(booking).toInt()}', isBold: true, isLarge: true),
            ]),
            const SizedBox(height: 16),
            _buildCard([
              const Text(
                'Apply Coupon',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _couponController,
                      style: const TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Enter coupon code',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        filled: true,
                        fillColor: const Color(0xFFFFF3EE).withOpacity(0.2),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(
                            color: Colors.black.withOpacity(0.06),
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: Color(0xFFE8470A),
                            width: 1.5,
                          ),
                        ),
                      ),
                      textCapitalization: TextCapitalization.characters,
                    ),
                  ),
                  const SizedBox(width: 12),
                  ScaleOnPress(
                    onTap: _applyCoupon,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Apply'),
                    ),
                  ),
                ],
              ),
              if (_couponApplied) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'PRONTO15 applied! 15% off',
                      style: const TextStyle(color: Color(0xFF22C55E)),
                    ),
                  ],
                ),
              ],
            ]),
            const SizedBox(height: 16),
            _buildCard([
              const Text(
                'Payment Method',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...['UPI', 'Credit/Debit Card', 'Cash on Service', 'Wallet (₹350)'].map(
                (method) => RadioListTile<String>(
                  title: Text(method),
                  value: method,
                  groupValue: _paymentMethod,
                  activeColor: const Color(0xFFE8470A),
                  contentPadding: EdgeInsets.zero,
                  onChanged: (v) {
                    setState(() {
                      _paymentMethod = v!;
                    });
                  },
                ),
              ),
            ]),
            const SizedBox(height: 16),
            _buildCard([
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Service Address',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  ScaleOnPress(
                    onTap: () {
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
                                'Select Address',
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 16),
                              ...List.generate(kAddresses.length, (index) {
                                final addr = kAddresses[index];
                                return ListTile(
                                  leading: const Icon(Icons.location_on, color: Color(0xFFE8470A)),
                                  title: Text(addr.label),
                                  subtitle: Text(addr.fullAddress),
                                  trailing: _selectedAddressIndex == index
                                      ? const Icon(Icons.check_circle, color: Color(0xFFE8470A))
                                      : null,
                                  onTap: () {
                                    setState(() {
                                      _selectedAddressIndex = index;
                                    });
                                    Navigator.pop(context);
                                  },
                                );
                              }),
                            ],
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Change',
                      style: TextStyle(
                        color: Color(0xFFE8470A),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.location_on, color: Color(0xFFE8470A)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      kAddresses[_selectedAddressIndex].fullAddress,
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ),
                ],
              ),
            ]),
            const SizedBox(height: 100),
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
                  const Text(
                    'Total payable',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  Text(
                    '₹${_total(booking).toInt()}',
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
                  onTap: _confirmBooking,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      'Confirm Booking',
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
        border: Border.all(
          color: Colors.black.withOpacity(0.04),
          width: 1,
        ),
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
}

class _SuccessSheet extends StatefulWidget {
  final String bookingId;
  final String date;
  final String time;
  final VoidCallback onDone;

  const _SuccessSheet({
    required this.bookingId,
    required this.date,
    required this.time,
    required this.onDone,
  });

  @override
  State<_SuccessSheet> createState() => _SuccessSheetState();
}

class _SuccessSheetState extends State<_SuccessSheet> with TickerProviderStateMixin {
  bool _isProcessing = true;
  late AnimationController _pulseController;
  late AnimationController _checkController;
  late Animation<double> _checkScaleAnimation;
  double _processingProgress = 0.0;
  Timer? _progressTimer;

  @override
  void initState() {
    super.initState();
    
    // Pulsing loading animation
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    // Elastic checkmark entrance animation
    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _checkScaleAnimation = CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    );

    // Simulate booking process with a smooth progress bar
    const duration = Duration(milliseconds: 1800);
    const intervals = 18;
    int currentStep = 0;
    
    _progressTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      currentStep++;
      if (mounted) {
        setState(() {
          _processingProgress = currentStep / intervals;
        });
      }
      if (currentStep >= intervals) {
        timer.cancel();
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
          _checkController.forward();
        }
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _checkController.dispose();
    _progressTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: _isProcessing ? _buildProcessingState() : _buildSuccessState(),
      ),
    );
  }

  Widget _buildProcessingState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 16),
        ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1.05).animate(
            CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
          ),
          child: Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3EE),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFE8470A).withOpacity(0.12), width: 2),
            ),
            child: const Icon(
              Icons.lock_clock,
              color: Color(0xFFE8470A),
              size: 38,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'Securing your slot...',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
            color: Color(0xFF1C1C1C),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Do not close the app. Reserving slot at ${widget.time}',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontFamily: 'Poppins'),
        ),
        const SizedBox(height: 24),
        // Smooth progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            height: 6,
            width: 220,
            child: LinearProgressIndicator(
              value: _processingProgress,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE8470A)),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8F3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.security, size: 14, color: Color(0xFFE8470A)),
              const SizedBox(width: 6),
              Text(
                '100% Secure doorstep services',
                style: TextStyle(color: Colors.grey.shade700, fontSize: 11, fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSuccessState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ScaleTransition(
          scale: _checkScaleAnimation,
          child: Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xFF22C55E),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x3322C55E),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 46,
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Booking Confirmed!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
            color: Color(0xFF1C1C1C),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Booking ID: ${widget.bookingId}',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontFamily: 'Poppins'),
        ),
        const SizedBox(height: 12),
        Text(
          'Our professional will arrive on\n${widget.date} at ${widget.time}',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade700, height: 1.4, fontSize: 13, fontFamily: 'Poppins'),
        ),
        const Divider(height: 32),
        // Live progress tracker
        const Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: EdgeInsets.only(left: 4),
            child: Text(
              'Booking Progress Tracker',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, fontFamily: 'Poppins', color: Color(0xFF1C1C1C)),
            ),
          ),
        ),
        const SizedBox(height: 14),
        _buildTrackerTimeline(),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: widget.onDone,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('View My Bookings', style: TextStyle(fontFamily: 'Poppins')),
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            Navigator.pop(context);
            Navigator.pop(context);
          },
          child: const Text('Back to Home', style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildTrackerTimeline() {
    final steps = [
      {'label': 'Confirmed', 'active': true, 'time': 'Just now'},
      {'label': 'Pro Assigned', 'active': true, 'time': 'Processing'},
      {'label': 'On the way', 'active': false, 'time': '--:--'},
      {'label': 'Arrived', 'active': false, 'time': '--:--'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(steps.length, (index) {
          final step = steps[index];
          final active = step['active'] as bool;
          
          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 2.5,
                        color: index == 0
                            ? Colors.transparent
                            : (active ? const Color(0xFF22C55E) : Colors.grey.shade200),
                      ),
                    ),
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: active ? const Color(0xFF22C55E) : Colors.white,
                        border: Border.all(
                          color: active ? const Color(0xFF22C55E) : Colors.grey.shade300,
                          width: 2,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: active
                          ? const Center(
                              child: Icon(Icons.check, size: 10, color: Colors.white),
                            )
                          : null,
                    ),
                    Expanded(
                      child: Container(
                        height: 2.5,
                        color: index == steps.length - 1
                            ? Colors.transparent
                            : (steps[index + 1]['active'] as bool ? const Color(0xFF22C55E) : Colors.grey.shade200),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  step['label'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: active ? FontWeight.bold : FontWeight.normal,
                    color: active ? const Color(0xFF1C1C1C) : Colors.grey.shade600,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  step['time'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 8,
                    color: active ? const Color(0xFF22C55E) : Colors.grey.shade400,
                    fontWeight: active ? FontWeight.bold : FontWeight.normal,
                    fontFamily: 'Poppins',
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}