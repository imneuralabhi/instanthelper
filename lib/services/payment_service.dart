import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../core/utils/snackbar_utils.dart';

class PaymentService {
  late Razorpay _razorpay;
  final BuildContext _context;
  final Function(PaymentSuccessResponse) onSuccess;
  final Function(PaymentFailureResponse) onFailure;

  PaymentService({
    required BuildContext context,
    required this.onSuccess,
    required this.onFailure,
  }) : _context = context {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void open({
    required String amount,
    required String name,
    required String description,
    required String bookingId,
    required String contact,
    String? email,
  }) {
    final keyId = dotenv.env['RAZORPAY_KEY_ID'] ?? '';

    var options = {
      'key': keyId,
      'amount': (double.parse(amount) * 100).toInt(),
      'name': name,
      'description': description,
      'external': {
        'wallets': ['paytm', 'phonepe', 'gpay'],
      },
      'prefill': {
        'contact': contact,
        if (email != null) 'email': email,
      },
      'notes': {
        'booking_id': bookingId,
      },
      'theme': {
        'color': '#1A7A3C',
      },
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      SnackbarUtils.showError(_context, 'Payment gateway error');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    onSuccess(response);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    onFailure(response);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    SnackbarUtils.showInfo(_context, 'Redirecting to ${response.walletName}...');
  }

  void dispose() {
    _razorpay.clear();
  }
}
