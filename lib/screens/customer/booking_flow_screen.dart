import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../data/services.dart';

class BookingFlowScreen extends StatefulWidget {
  final Service service;
  const BookingFlowScreen({super.key, required this.service});

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen> {
  int _currentStep = 0;
  String _selectedDate = 'Today';
  String _selectedSlot = '10:00 AM - 12:00 PM';
  String _selectedAddress = 'C-210, Connaught Place, Delhi';
  String _selectedPayment = 'UPI';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Book Service'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Stepper(
        type: StepperType.vertical,
        currentStep: _currentStep,
        onStepContinue: _currentStep < 5 ? () => setState(() => _currentStep += 1) : null,
        onStepCancel: _currentStep > 0 ? () => setState(() => _currentStep -= 1) : null,
        controlsBuilder: (context, details) {
          final isLast = _currentStep == 5;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: isLast ? null : details.onStepContinue,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.customerPrimary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text(isLast ? 'Done' : 'Continue'),
                  ),
                ),
                if (_currentStep > 0) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: details.onStepCancel,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Back', style: TextStyle(color: AppColors.textSecondary)),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
        steps: [
          Step(
            title: const Text('Select service'),
            isActive: _currentStep >= 0,
            content: _ServiceSummary(service: widget.service),
          ),
          Step(
            title: const Text('Select date'),
            isActive: _currentStep >= 1,
            content: _DatePicker(
              selected: _selectedDate,
              onChanged: (v) => setState(() => _selectedDate = v),
            ),
          ),
          Step(
            title: const Text('Select slot'),
            isActive: _currentStep >= 2,
            content: _SlotPicker(
              selected: _selectedSlot,
              onChanged: (v) => setState(() => _selectedSlot = v),
            ),
          ),
          Step(
            title: const Text('Add address'),
            isActive: _currentStep >= 3,
            content: _AddressPicker(
              selected: _selectedAddress,
              onChanged: (v) => setState(() => _selectedAddress = v),
            ),
          ),
          Step(
            title: const Text('Payment'),
            isActive: _currentStep >= 4,
            content: _PaymentPicker(
              selected: _selectedPayment,
              onChanged: (v) => setState(() => _selectedPayment = v),
            ),
          ),
          Step(
            title: const Text('Confirmation'),
            isActive: _currentStep >= 5,
            content: _ConfirmationSummary(
              service: widget.service,
              date: _selectedDate,
              slot: _selectedSlot,
              address: _selectedAddress,
              payment: _selectedPayment,
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceSummary extends StatelessWidget {
  final Service service;
  const _ServiceSummary({required this.service});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Container(
            width: 46, height: 46,
            decoration: BoxDecoration(color: AppColors.customerPrimaryLight, borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(service.emoji, style: const TextStyle(fontSize: 24))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(service.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
              const SizedBox(height: 4),
              Text(service.description, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ]),
          ),
          Text('₹${service.startingPrice}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text)),
        ],
      ),
    );
  }
}

class _DatePicker extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;

  const _DatePicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final dates = ['Today', 'Tomorrow', 'Sun, 26 May', 'Mon, 27 May', 'Tue, 28 May'];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: dates.map((d) {
        final active = selected == d;
        return GestureDetector(
          onTap: () => onChanged(d),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: active ? AppColors.customerPrimary : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: active ? AppColors.customerPrimary : AppColors.border),
            ),
            child: Text(d, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600,
              color: active ? Colors.white : AppColors.textSecondary)),
          ),
        );
      }).toList(),
    );
  }
}

class _SlotPicker extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _SlotPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final slots = ['08:00 AM - 10:00 AM', '10:00 AM - 12:00 PM', '12:00 PM - 2:00 PM', '4:00 PM - 6:00 PM'];
    return Column(
      children: slots.map((s) {
        final active = selected == s;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: active ? AppColors.customerPrimaryLight : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: active ? AppColors.customerPrimary : AppColors.border),
          ),
          child: ListTile(
            onTap: () => onChanged(s),
            title: Text(s, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
            trailing: Icon(active ? Icons.check_circle : Icons.circle_outlined, color: AppColors.customerPrimary),
          ),
        );
      }).toList(),
    );
  }
}

class _AddressPicker extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _AddressPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final addresses = [
      'C-210, Connaught Place, Delhi',
      '48, Sector 32, Noida',
      '2nd Floor, Udyog Vihar, Gurgaon',
    ];
    return Column(
      children: addresses.map((a) {
        final active = selected == a;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: active ? AppColors.customerPrimaryLight : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: active ? AppColors.customerPrimary : AppColors.border),
          ),
          child: ListTile(
            onTap: () => onChanged(a),
            title: Text(a, style: const TextStyle(fontSize: 12, color: AppColors.text)),
            trailing: Icon(active ? Icons.check_circle : Icons.circle_outlined, color: AppColors.customerPrimary),
          ),
        );
      }).toList(),
    );
  }
}

class _PaymentPicker extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _PaymentPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final methods = ['UPI', 'Card', 'Wallet', 'COD'];
    return Column(
      children: methods.map((m) {
        final active = selected == m;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: active ? AppColors.customerPrimaryLight : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: active ? AppColors.customerPrimary : AppColors.border),
          ),
          child: ListTile(
            onTap: () => onChanged(m),
            title: Text(m, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
            trailing: Icon(active ? Icons.check_circle : Icons.circle_outlined, color: AppColors.customerPrimary),
          ),
        );
      }).toList(),
    );
  }
}

class _ConfirmationSummary extends StatelessWidget {
  final Service service;
  final String date;
  final String slot;
  final String address;
  final String payment;

  const _ConfirmationSummary({
    required this.service,
    required this.date,
    required this.slot,
    required this.address,
    required this.payment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [
            Icon(Icons.check_circle, color: AppColors.customerPrimary),
            SizedBox(width: 8),
            Text('Ready to confirm', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.text)),
          ]),
          const SizedBox(height: 10),
          _SummaryRow(label: 'Service', value: service.name),
          _SummaryRow(label: 'Date', value: date),
          _SummaryRow(label: 'Slot', value: slot),
          _SummaryRow(label: 'Address', value: address),
          _SummaryRow(label: 'Payment', value: payment),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(color: AppColors.customerPrimary, borderRadius: BorderRadius.circular(12)),
            child: const Text('Place Booking', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text))),
        ],
      ),
    );
  }
}
