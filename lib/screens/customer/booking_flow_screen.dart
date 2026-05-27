import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../data/services.dart';
import '../../widgets/scale_on_press.dart';

class BookingFlowScreen extends StatefulWidget {
  final Service service;
  const BookingFlowScreen({super.key, required this.service});

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  // Selected values
  String _selectedDate = 'Today';
  String _selectedSlot = '10:00 AM - 12:00 PM';
  String _selectedAddress = 'B-42, Sector 15, Noida, UP';
  String _selectedPayment = 'UPI';
  
  // Coupon
  final TextEditingController _couponController = TextEditingController();
  bool _couponApplied = false;
  double _discount = 0.0;

  // Final animation states
  bool _isBookingPlaced = false;
  bool _isProcessing = false;
  double _processingProgress = 0.0;
  Timer? _progressTimer;
  late AnimationController _pulseController;
  late AnimationController _checkController;
  late Animation<double> _checkScaleAnimation;
  String _generatedBookingId = '';

  final List<String> _dates = ['Today', 'Tomorrow', 'Sun, 26 May', 'Mon, 27 May', 'Tue, 28 May'];
  final List<String> _slots = [
    '08:00 AM - 10:00 AM',
    '10:00 AM - 12:00 PM',
    '12:00 PM - 02:00 PM',
    '04:00 PM - 06:00 PM'
  ];
  final List<String> _addresses = [
    'B-42, Sector 15, Noida, UP (Home)',
    'Tower A, Cyber City, Gurugram, HR (Work)',
    '12, MG Road, Bangalore, KA (Other)'
  ];

  double get _platformFee => 29.0;
  double get _total => widget.service.startingPrice - _discount + _platformFee;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _checkScaleAnimation = CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _couponController.dispose();
    _pulseController.dispose();
    _checkController.dispose();
    _progressTimer?.cancel();
    super.dispose();
  }

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    if (code == 'PRONTO15') {
      setState(() {
        _discount = widget.service.startingPrice * 0.15;
        _couponApplied = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('🎉 15% discount applied!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ Invalid coupon code. Try PRONTO15')),
      );
    }
  }

  void _placeBooking() {
    final random = Random();
    _generatedBookingId = 'BK${100 + random.nextInt(900)}';
    
    setState(() {
      _isBookingPlaced = true;
      _isProcessing = true;
      _processingProgress = 0.0;
    });

    _pulseController.repeat(reverse: true);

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
        _pulseController.stop();
        if (mounted) {
          setState(() {
            _isProcessing = false;
          });
          _checkController.forward();
        }
      }
    });
  }

  void _nextPage() {
    if (_currentStep < 2) {
      _pageController.animateToPage(
        _currentStep + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _placeBooking();
    }
  }

  void _prevPage() {
    if (_currentStep > 0) {
      _pageController.animateToPage(
        _currentStep - 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isBookingPlaced) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: _isProcessing ? _buildProcessingScreen() : _buildSuccessScreen(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Book Service'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.text),
          onPressed: _prevPage,
        ),
      ),
      body: Column(
        children: [
          _buildProgressTracker(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (page) {
                setState(() {
                  _currentStep = page;
                });
              },
              children: [
                _buildSlotSelectionStep(),
                _buildAddressStep(),
                _buildConfirmStep(),
              ],
            ),
          ),
          _buildStickyBottomBar(),
        ],
      ),
    );
  }

  // --- Step 1: Slot Selection ---
  Widget _buildSlotSelectionStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildServiceSummary(),
          const SizedBox(height: 18),
          
          // Date selection
          const Text(
            'Select Date',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final date = _dates[index];
                final isSelected = _selectedDate == date;
                final isToday = date == 'Today';

                return ScaleOnPress(
                  onTap: () => setState(() => _selectedDate = date),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 80,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.customerPrimary : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected ? AppColors.customerPrimary : AppColors.border,
                            width: 1.5,
                          ),
                          boxShadow: isSelected ? [
                            BoxShadow(
                              color: AppColors.customerPrimary.withOpacity(0.15),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ] : [],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isToday ? 'TODAY' : (date.contains(',') ? date.split(',')[0].toUpperCase() : 'DAY'),
                              style: TextStyle(
                                fontSize: 9, 
                                fontWeight: FontWeight.bold, 
                                color: isSelected ? Colors.white70 : Colors.grey.shade500,
                                fontFamily: 'Poppins'
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              isToday ? 'Now' : (date.contains(',') ? date.split(',')[1].trim().split(' ')[0] : date.substring(0, min(date.length, 3))),
                              style: TextStyle(
                                fontSize: 16, 
                                fontWeight: FontWeight.bold, 
                                color: isSelected ? Colors.white : AppColors.text,
                                fontFamily: 'Poppins'
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              isToday ? 'Instant' : (date.contains(',') ? date.split(',')[1].trim().split(' ')[1] : ''),
                              style: TextStyle(
                                fontSize: 9, 
                                color: isSelected ? Colors.white90 : AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'Poppins'
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isToday)
                        Positioned(
                          top: -6,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFF1C1C1C) : const Color(0xFF22C55E),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'FASTEST',
                                style: TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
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
          const SizedBox(height: 22),

          // Time selection
          const Text(
            'Select Time Slot',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 10),
          ..._slots.map((slot) {
            final isSelected = _selectedSlot == slot;
            final isRecommended = slot.contains('10:00 AM');
            
            IconData slotIcon = Icons.wb_sunny_outlined;
            if (slot.contains('08:00') || slot.contains('10:00')) {
              slotIcon = Icons.light_mode_outlined;
            } else if (slot.contains('12:00')) {
              slotIcon = Icons.wb_sunny_outlined;
            } else {
              slotIcon = Icons.wb_twilight;
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              child: ScaleOnPress(
                onTap: () => setState(() => _selectedSlot = slot),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.customerPrimaryLight : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected ? AppColors.customerPrimary : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        slotIcon,
                        color: isSelected ? AppColors.customerPrimary : Colors.grey,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          slot,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            color: AppColors.text,
                            fontFamily: 'Poppins'
                          ),
                        ),
                      ),
                      if (isRecommended)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF22C55E).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'RECOMMENDED',
                            style: TextStyle(fontSize: 8, color: Color(0xFF22C55E), fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                          ),
                        ),
                      const SizedBox(width: 8),
                      Icon(
                        isSelected ? Icons.check_circle : Icons.circle_outlined,
                        color: AppColors.customerPrimary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // --- Step 2: Address Selection ---
  Widget _buildAddressStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Delivery Address',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 6),
          const Text(
            'Select where you want the professional to arrive',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 18),
          
          ..._addresses.map((address) {
            final isSelected = _selectedAddress == address;
            final isHome = address.contains('Home');
            final isWork = address.contains('Work');
            
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              child: ScaleOnPress(
                onTap: () => setState(() => _selectedAddress = address),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.customerPrimaryLight : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? AppColors.customerPrimary : AppColors.border,
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white : const Color(0xFFFFF3EE),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isHome ? Icons.home_outlined : (isWork ? Icons.work_outline : Icons.location_on_outlined),
                          color: AppColors.customerPrimary,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isHome ? 'Home' : (isWork ? 'Office' : 'Other Address'),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.text,
                                fontFamily: 'Poppins'
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              address.split('(')[0].trim(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                                height: 1.3,
                                fontFamily: 'Poppins'
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        isSelected ? Icons.check_circle : Icons.circle_outlined,
                        color: AppColors.customerPrimary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          
          const SizedBox(height: 10),
          ScaleOnPress(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Adding custom addresses coming soon!')),
              );
            },
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add New Address'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Step 3: Checkout & Payment ---
  Widget _buildConfirmStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order summary card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order Summary',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.customerPrimaryLight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(widget.service.emoji, style: const TextStyle(fontSize: 22)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.service.name,
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
                          ),
                          Text(
                            '${_selectedDate} • ${_selectedSlot}',
                            style: const TextStyle(fontSize: 11, color: AppColors.customerPrimary, fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24, color: AppColors.border),
                _buildPriceRow('Service Starting Fee', '₹${widget.service.startingPrice}'),
                _buildPriceRow('Platform Booking Fee', '₹${_platformFee.toInt()}'),
                if (_couponApplied)
                  _buildPriceRow('Discount Promo', '-₹${_discount.toInt()}', isDiscount: true),
                const Divider(height: 20),
                _buildPriceRow('Total Amount', '₹${_total.toInt()}', isBold: true),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Coupon section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Apply Promo Code',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _couponController,
                        style: const TextStyle(fontSize: 13, fontFamily: 'Poppins'),
                        decoration: InputDecoration(
                          hintText: 'Enter PRONTO15',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          filled: true,
                          fillColor: const Color(0xFFFFF8F3),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: AppColors.customerPrimary, width: 1.5),
                          ),
                        ),
                        textCapitalization: TextCapitalization.characters,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ScaleOnPress(
                      onTap: _applyCoupon,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Apply', style: TextStyle(fontSize: 13, fontFamily: 'Poppins')),
                      ),
                    ),
                  ],
                ),
                if (_couponApplied) ...[
                  const SizedBox(height: 10),
                  const Row(
                    children: [
                      Icon(Icons.check_circle, color: Color(0xFF22C55E), size: 16),
                      SizedBox(width: 6),
                      Text(
                        '15% discount applied successfully!',
                        style: TextStyle(color: Color(0xFF22C55E), fontSize: 11, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Payment selection
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Payment Mode',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
                ),
                const SizedBox(height: 8),
                ...['UPI', 'Credit / Debit Card', 'Cash on Service', 'Pronto Wallet'].map((method) {
                  final active = _selectedPayment == method;
                  return RadioListTile<String>(
                    title: Text(
                      method, 
                      style: TextStyle(
                        fontSize: 13, 
                        fontWeight: active ? FontWeight.bold : FontWeight.w500,
                        color: AppColors.text,
                        fontFamily: 'Poppins'
                      ),
                    ),
                    value: method,
                    groupValue: _selectedPayment,
                    activeColor: AppColors.customerPrimary,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (val) {
                      setState(() {
                        _selectedPayment = val!;
                      });
                    },
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Sub-widgets & UI Helpers ---
  Widget _buildProgressTracker() {
    final stepTitles = ['Select Slot', 'Address', 'Checkout'];
    
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
      border: const Border(bottom: BorderSide(color: AppColors.border)),
      child: Row(
        children: List.generate(stepTitles.length, (index) {
          final isCompleted = index < _currentStep;
          final isCurrent = index == _currentStep;
          
          return Expanded(
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? const Color(0xFF22C55E)
                        : (isCurrent ? AppColors.customerPrimary : Colors.white),
                    border: Border.all(
                      color: isCompleted
                          ? const Color(0xFF22C55E)
                          : (isCurrent ? AppColors.customerPrimary : Colors.grey.shade300),
                      width: 2,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.check, size: 12, color: Colors.white)
                        : Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: isCurrent ? Colors.white : Colors.grey.shade650,
                              fontFamily: 'Poppins'
                            ),
                          ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  stepTitles[index],
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isCurrent || isCompleted ? FontWeight.bold : FontWeight.normal,
                    color: isCurrent || isCompleted ? AppColors.text : AppColors.textTertiary,
                    fontFamily: 'Poppins'
                  ),
                ),
                if (index < stepTitles.length - 1)
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      height: 1.5,
                      color: isCompleted ? const Color(0xFF22C55E) : Colors.grey.shade200,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildServiceSummary() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(widget.service.emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, 
              children: [
                Text(
                  widget.service.name, 
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins')
                ),
                const SizedBox(height: 3),
                Text(
                  widget.service.description, 
                  maxLines: 1, 
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontFamily: 'Poppins')
                ),
              ]
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '₹${widget.service.startingPrice}', 
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins')
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isBold = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isBold ? 14 : 12,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? AppColors.text : AppColors.textSecondary,
              fontFamily: 'Poppins'
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isBold ? 16 : 12,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
              color: isDiscount 
                  ? const Color(0xFF22C55E) 
                  : (isBold ? AppColors.customerPrimary : AppColors.text),
              fontFamily: 'Poppins'
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStickyBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Cost',
                  style: TextStyle(color: AppColors.textTertiary, fontSize: 10, fontFamily: 'Poppins'),
                ),
                Text(
                  '₹${_total.toInt()}',
                  style: const TextStyle(
                    color: AppColors.customerPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins'
                  ),
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: ScaleOnPress(
                onTap: _nextPage,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    _currentStep == 2 ? 'Place Booking' : 'Continue →',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Placing Booking simulated Processing Screen ---
  Widget _buildProcessingScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: Tween<double>(begin: 0.9, end: 1.06).animate(
                CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
              ),
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.customerPrimaryLight,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.customerPrimary.withOpacity(0.15), width: 2.5),
                ),
                child: const Center(
                  child: Icon(Icons.lock_clock, color: AppColors.customerPrimary, size: 36),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Securing your booking slot...',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
            ),
            const SizedBox(height: 8),
            const Text(
              'Reserving professional matching your details',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontFamily: 'Poppins'),
            ),
            const SizedBox(height: 32),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                height: 6,
                width: 200,
                child: LinearProgressIndicator(
                  value: _processingProgress,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.customerPrimary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Confirmed Success Screen ---
  Widget _buildSuccessScreen() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      child: Column(
        children: [
          const SizedBox(height: 20),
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
                    color: Color(0x3022C55E),
                    blurRadius: 16,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.check, color: Colors.white, size: 48),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Booking Confirmed!',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 6),
          Text(
            'Booking ID: $_generatedBookingId',
            style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, fontWeight: FontWeight.w600, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 12),
          Text(
            'Our professional will arrive on\n$_selectedDate at $_selectedSlot',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4, fontFamily: 'Poppins'),
          ),
          
          const SizedBox(height: 16),
          const Divider(height: 24),
          
          // Timeline tracker
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Booking Progress Tracker',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Poppins'),
            ),
          ),
          const SizedBox(height: 16),
          _buildSuccessTrackerTimeline(),
          
          const SizedBox(height: 36),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Back to Home', style: TextStyle(fontFamily: 'Poppins')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessTrackerTimeline() {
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
                    color: active ? const Color(0xFF1C1C1C) : Colors.grey.shade550,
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
