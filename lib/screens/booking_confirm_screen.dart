import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/dummy_data.dart';
import '../services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/scale_on_press.dart';

class BookingConfirmScreen extends StatefulWidget {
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
  State<BookingConfirmScreen> createState() => _BookingConfirmScreenState();
}

class _BookingConfirmScreenState extends State<BookingConfirmScreen> {
  String _couponCode = '';
  double _discount = 0;
  String _paymentMethod = 'UPI';
  bool _couponApplied = false;
  final TextEditingController _couponController = TextEditingController();
  int _selectedAddressIndex = 0;
  bool _isBooking = false;

  double get _platformFee => 29;
  double get _total => widget.service.price - _discount + _platformFee;

  void _applyCoupon() {
    final code = _couponController.text.trim().toUpperCase();
    if (code == 'PRONTO15') {
      setState(() {
        _discount = widget.service.price * 0.15;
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

  Future<void> _confirmBooking() async {
    if (_isBooking) return;
    setState(() => _isBooking = true);

    final random = Random();
    final fallbackId = 'BK${100 + random.nextInt(900)}';
    String bookingId = fallbackId;

    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      final addressId = kAddresses[_selectedAddressIndex].label; // use label as placeholder

      if (userId != null) {
        final booking = await SupabaseService.createBooking({
          'user_id': userId,
          'service_id': widget.service.id,
          'address_id': addressId,
          'booking_number': fallbackId,
          'base_amount': widget.service.price,
          'discount_amount': _discount,
          'final_amount': _total,
          'payment_method': _paymentMethod,
          'payment_status': 'PENDING',
          'coupon_code': _couponApplied ? _couponController.text.trim().toUpperCase() : null,
          'status': 'REQUESTED',
        });
        if (booking != null) {
          bookingId = booking.bookingNumber;
        }
      }
    } catch (_) {
      // silently fall back to local ID
    } finally {
      if (mounted) setState(() => _isBooking = false);
    }

    if (!mounted) return;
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
                          widget.service.category,
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                        Text(
                          '${widget.date} • ${widget.time}',
                          style: const TextStyle(color: Color(0xFFE8470A), fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              _priceRow('Service Fee', '₹${widget.service.price.toInt()}'),
              _priceRow('Platform Fee', '₹${_platformFee.toInt()}'),
              if (_couponApplied)
                _priceRow('Discount', '-₹${_discount.toInt()}', color: const Color(0xFF22C55E)),
              const Divider(),
              _priceRow('Total', '₹${_total.toInt()}', isBold: true, isLarge: true),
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
                    '₹${_total.toInt()}',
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
                  onTap: _isBooking ? () {} : _confirmBooking,
                  child: ElevatedButton(
                    onPressed: _isBooking ? null : () {},
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: _isBooking
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Confirm Booking',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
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

class _SuccessSheet extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(
              color: Color(0xFF22C55E),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 48,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Booking Confirmed!',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Booking ID: $bookingId',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(
            'Our professional will arrive on\n$date at $time',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const Divider(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onDone,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('View My Bookings'),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }
}