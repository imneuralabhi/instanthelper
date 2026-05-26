import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../data/services.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  String _mainTab = 'Upcoming';
  String _subTab = 'One-time';

  List<Booking> get _displayed {
    if (_mainTab == 'Upcoming') return kMockBookings.where((b) => b.status == 'upcoming').toList();
    return kMockBookings.where((b) => b.status != 'upcoming').toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Your bookings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.text)),
                  const SizedBox(height: 14),
                  Row(children: ['Upcoming', 'Past'].map((tab) {
                    final active = _mainTab == tab;
                    return Expanded(child: GestureDetector(
                      onTap: () => setState(() => _mainTab = tab),
                      child: Column(children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(tab, style: TextStyle(fontSize: 15,
                            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                            color: active ? AppColors.customerPrimary : AppColors.textSecondary)),
                        ),
                        if (active) Container(height: 2.5, color: AppColors.customerPrimary),
                      ]),
                    ));
                  }).toList()),
                ],
              ),
            ),
          ),
        ),
        if (_mainTab == 'Upcoming')
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Container(
              decoration: BoxDecoration(color: const Color(0xFFf3f4f6), borderRadius: BorderRadius.circular(24)),
              padding: const EdgeInsets.all(3),
              child: Row(children: ['One-time', 'Recurring'].map((tab) {
                final active = _subTab == tab;
                return Expanded(child: GestureDetector(
                  onTap: () => setState(() => _subTab = tab),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: active ? AppColors.customerPrimary : Colors.transparent,
                      borderRadius: BorderRadius.circular(21),
                    ),
                    child: Text(tab, textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
                        color: active ? Colors.white : AppColors.textSecondary)),
                  ),
                ));
              }).toList()),
            ),
          ),
        Expanded(
          child: _displayed.isEmpty
            ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('📅', style: TextStyle(fontSize: 72)),
                SizedBox(height: 16),
                Text('No bookings found', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
                SizedBox(height: 6),
                Text('Book a service from the Home tab', style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
              ]))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _displayed.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => _BookingCard(booking: _displayed[i]),
              ),
        ),
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Booking booking;
  const _BookingCard({required this.booking});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> conf;
    switch (booking.status) {
      case 'upcoming': conf = {'dot': AppColors.customerPrimary, 'label': 'Upcoming', 'bg': AppColors.customerPrimaryLight, 'text': AppColors.customerPrimaryDark}; break;
      case 'completed': conf = {'dot': AppColors.textSecondary, 'label': 'Completed', 'bg': const Color(0xFFf3f4f6), 'text': const Color(0xFF374151)}; break;
      default: conf = {'dot': AppColors.error, 'label': 'Cancelled', 'bg': const Color(0xFFfee2e2), 'text': const Color(0xFFb91c1c)};
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2))]),
      child: Column(
        children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(booking.serviceName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 4),
              Text('${booking.workerName} · ⭐ ${booking.workerRating}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ])),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(color: conf['bg'] as Color, borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 6, height: 6, decoration: BoxDecoration(color: conf['dot'] as Color, shape: BoxShape.circle)),
                const SizedBox(width: 5),
                Text(conf['label'] as String, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: conf['text'] as Color)),
              ]),
            ),
          ]),
          const Divider(height: 24, color: AppColors.border),
          Row(children: [
            const Icon(Icons.calendar_today, size: 12, color: AppColors.textSecondary),
            const SizedBox(width: 5),
            Text(booking.date, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            const SizedBox(width: 14),
            const Icon(Icons.access_time, size: 12, color: AppColors.textSecondary),
            const SizedBox(width: 5),
            Text(booking.time, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            const Spacer(),
            Text('₹${booking.price}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
          ]),
          if (booking.status == 'upcoming') ...[
            const SizedBox(height: 12),
            Row(children: [
              _timelineStep(label: 'Requested', active: true),
              _timelineConnector(active: true),
              _timelineStep(label: 'Accepted', active: true),
              _timelineConnector(active: false),
              _timelineStep(label: 'On the way', active: false),
              _timelineConnector(active: false),
              _timelineStep(label: 'Arrived', active: false),
            ]),
          ],
          if (booking.status == 'upcoming') ...[
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(border: Border.all(color: AppColors.customerPrimary, width: 1.5), borderRadius: BorderRadius.circular(10)),
                child: const Text('Track Service', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.customerPrimary)),
              )),
              const SizedBox(width: 10),
              Expanded(child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(10)),
                child: const Text('Cancel', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
              )),
            ]),
          ],
          if (booking.status == 'completed') ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(color: const Color(0xFFfef3c7), borderRadius: BorderRadius.circular(10)),
              child: const Text('⭐ Rate & Review', textAlign: TextAlign.center, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF92400e))),
            ),
          ],
        ],
      ),
    );
  }

  Widget _timelineStep({required String label, required bool active}) {
    return Column(children: [
      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: active ? AppColors.customerPrimary : AppColors.border,
          shape: BoxShape.circle,
        ),
      ),
      const SizedBox(height: 4),
      Text(label, style: TextStyle(fontSize: 9, color: active ? AppColors.customerPrimary : AppColors.textSecondary)),
    ]);
  }

  Widget _timelineConnector({required bool active}) {
    return Expanded(
      child: Container(
        height: 1.5,
        color: active ? AppColors.customerPrimary : AppColors.border,
      ),
    );
  }
}
