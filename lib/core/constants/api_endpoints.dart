class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = '/api';

  // Auth
  static const String sendOtp = '$baseUrl/auth/customer/send-otp';
  static const String verifyOtp = '$baseUrl/auth/customer/verify-otp';
  static const String workerLogin = '$baseUrl/auth/worker/login';
  static const String refreshToken = '$baseUrl/auth/refresh-token';
  static const String logout = '$baseUrl/auth/logout';

  // Customer
  static const String customerProfile = '$baseUrl/customer/profile';
  static const String customerAddresses = '$baseUrl/customer/addresses';
  static String customerAddressById(String id) => '$baseUrl/customer/addresses/$id';

  // Services
  static const String services = '$baseUrl/services';
  static String serviceById(String id) => '$baseUrl/services/$id';
  static String servicesByCategory(String category) => '$baseUrl/services/category/$category';
  static String servicesSearch(String query) => '$baseUrl/services/search?q=$query';
  static const String serviceBanners = '$baseUrl/services/banners';

  // Bookings
  static const String bookings = '$baseUrl/bookings';
  static String bookingById(String id) => '$baseUrl/bookings/$id';
  static String cancelBooking(String id) => '$baseUrl/bookings/$id/cancel';
  static String bookingSlots(String serviceId, String date) =>
      '$baseUrl/bookings/slots?serviceId=$serviceId&date=$date';

  // Worker
  static const String workerProfile = '$baseUrl/worker/profile';
  static const String workerAvailability = '$baseUrl/worker/availability';
  static const String workerJobs = '$baseUrl/worker/jobs';
  static String workerJobById(String id) => '$baseUrl/worker/jobs/$id';
  static String acceptJob(String id) => '$baseUrl/worker/jobs/$id/accept';
  static String rejectJob(String id) => '$baseUrl/worker/jobs/$id/reject';
  static String updateJobStatus(String id) => '$baseUrl/worker/jobs/$id/status';
  static String uploadJobPhoto(String id) => '$baseUrl/worker/jobs/$id/upload-photo';
  static const String workerEarnings = '$baseUrl/worker/earnings';

  // Wallet
  static const String wallet = '$baseUrl/wallet';
  static const String addMoney = '$baseUrl/wallet/add-money';
  static const String walletTransactions = '$baseUrl/wallet/transactions';
  static const String withdraw = '$baseUrl/wallet/withdraw';

  // Chat
  static String chatMessages(String bookingId) => '$baseUrl/chat/$bookingId/messages';
  static String chatSend(String bookingId) => '$baseUrl/chat/$bookingId/send';

  // Reviews
  static const String reviews = '$baseUrl/reviews';
  static String reviewsByWorker(String workerId) => '$baseUrl/reviews/worker/$workerId';

  // Referrals
  static const String referralCode = '$baseUrl/referral/my-code';
  static const String referralHistory = '$baseUrl/referral/history';

  // Notifications
  static const String notifications = '$baseUrl/notifications';
  static String readNotification(String id) => '$baseUrl/notifications/$id/read';
  static const String readAllNotifications = '$baseUrl/notifications/read-all';
}
