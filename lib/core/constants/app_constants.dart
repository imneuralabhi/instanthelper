class AppConstants {
  AppConstants._();

  static const String appName = 'Pronto';
  static const String appVersion = '1.0.0';
  static const int splashDurationSeconds = 2;
  static const int otpLength = 6;
  static const int otpExpiryMinutes = 5;
  static const int otpResendCooldownSeconds = 60;
  static const int tokenRefreshBufferMinutes = 5;
  static const int maxAddressCount = 5;
  static const double referralRewardAmount = 50.0;
  static const double minWalletAddAmount = 100.0;
  static const double maxWalletAddAmount = 10000.0;
  static const double minWithdrawalAmount = 500.0;
  static const int nearbyWorkerRadiusKm = 10;
  static const int bannerAutoScrollSeconds = 3;
  static const int chatTypingTimeoutSeconds = 3;
  static const int socketReconnectAttempts = 5;
  static const int socketReconnectDelaySeconds = 2;

  static const String defaultCountryCode = 'IN';
  static const String defaultPhonePrefix = '+91';
  static const int phoneLength = 10;

  static const String customerRole = 'CUSTOMER';
  static const String workerRole = 'WORKER';

  static const List<String> bookingStatuses = [
    'REQUESTED',
    'ACCEPTED',
    'ON_THE_WAY',
    'ARRIVED',
    'IN_PROGRESS',
    'COMPLETED',
    'CANCELLED',
  ];

  static const List<String> paymentMethods = ['UPI', 'CARD', 'WALLET', 'COD'];

  static const List<String> serviceCategories = [
    'All',
    'Cleaning',
    'Laundry',
    'AC Repair',
    'Repairs',
    'Painting',
  ];

  static const List<String> addressLabels = ['Home', 'Work', 'Other'];

  static const List<double> walletAmountOptions = [100, 200, 500, 1000];
}
