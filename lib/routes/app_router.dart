import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../routes/route_names.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/role_selection/role_selection_screen.dart';
import '../features/auth/customer/screens/phone_input_screen.dart';
import '../features/auth/customer/screens/otp_verify_screen.dart';
import '../features/auth/worker/screens/worker_login_screen.dart';
import '../features/customer/home/screens/customer_home_screen.dart';
import '../features/customer/search/screens/search_screen.dart';
import '../features/customer/booking/screens/service_detail_screen.dart';
import '../features/customer/booking/screens/slot_picker_screen.dart';
import '../features/customer/booking/screens/address_screen.dart';
import '../features/customer/booking/screens/booking_summary_screen.dart';
import '../features/customer/booking/screens/payment_screen.dart';
import '../features/customer/booking/screens/booking_confirmed_screen.dart';
import '../features/customer/tracking/screens/live_tracking_screen.dart';
import '../features/customer/wallet/screens/wallet_screen.dart';
import '../features/customer/referral/screens/referral_screen.dart';
import '../features/customer/profile/screens/customer_profile_screen.dart';
import '../features/customer/profile/screens/edit_profile_screen.dart';
import '../features/customer/profile/screens/saved_addresses_screen.dart';
import '../features/customer/profile/screens/booking_history_screen.dart';
import '../features/customer/profile/screens/notifications_screen.dart';
import '../features/customer/profile/screens/help_center_screen.dart';
import '../features/chat/screens/chat_screen.dart';
import '../features/ratings/screens/rating_screen.dart';
import '../features/worker/dashboard/screens/worker_home_screen.dart';
import '../features/worker/jobs/screens/job_detail_screen.dart';
import '../features/worker/jobs/screens/active_job_screen.dart';
import '../features/worker/jobs/screens/job_history_screen.dart';
import '../features/worker/earnings/screens/worker_earnings_screen.dart';
import '../features/worker/profile/screens/worker_profile_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  routes: [
    GoRoute(
      path: RouteNames.splash,
      builder: (_, __) => const SplashScreen(),
    ),
    GoRoute(
      path: RouteNames.onboarding,
      builder: (_, __) => const OnboardingScreen(),
    ),
    GoRoute(
      path: RouteNames.roleSelection,
      builder: (_, __) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: RouteNames.phoneInput,
      builder: (_, __) => const PhoneInputScreen(),
    ),
    GoRoute(
      path: RouteNames.otpVerify,
      builder: (_, state) {
        final phone = state.uri.queryParameters['phone'] ?? '';
        return OtpVerifyScreen(phone: phone);
      },
    ),
    GoRoute(
      path: RouteNames.workerLogin,
      builder: (_, __) => const WorkerLoginScreen(),
    ),
    GoRoute(
      path: RouteNames.customerHome,
      builder: (_, __) => const CustomerHomeScreen(),
    ),
    GoRoute(
      path: RouteNames.search,
      builder: (_, __) => const SearchScreen(),
    ),
    GoRoute(
      path: RouteNames.serviceDetail,
      builder: (_, state) {
        final serviceId = state.uri.queryParameters['id'] ?? '';
        return ServiceDetailScreen(serviceId: serviceId);
      },
    ),
    GoRoute(
      path: RouteNames.slotPicker,
      builder: (_, state) {
        final serviceId = state.uri.queryParameters['serviceId'] ?? '';
        return SlotPickerScreen(serviceId: serviceId);
      },
    ),
    GoRoute(
      path: RouteNames.addressSelection,
      builder: (_, __) => const AddressScreen(),
    ),
    GoRoute(
      path: RouteNames.bookingSummary,
      builder: (_, state) {
        final bookingData = state.extra as Map<String, dynamic>?;
        return BookingSummaryScreen(bookingData: bookingData);
      },
    ),
    GoRoute(
      path: RouteNames.payment,
      builder: (_, state) {
        final bookingData = state.extra as Map<String, dynamic>?;
        return PaymentScreen(bookingData: bookingData);
      },
    ),
    GoRoute(
      path: RouteNames.bookingConfirmed,
      builder: (_, state) {
        final bookingNumber = state.uri.queryParameters['bookingNumber'] ?? '';
        return BookingConfirmedScreen(bookingNumber: bookingNumber);
      },
    ),
    GoRoute(
      path: RouteNames.liveTracking,
      builder: (_, state) {
        final bookingId = state.uri.queryParameters['id'] ?? '';
        return LiveTrackingScreen(bookingId: bookingId);
      },
    ),
    GoRoute(
      path: RouteNames.wallet,
      builder: (_, __) => const WalletScreen(),
    ),
    GoRoute(
      path: RouteNames.referral,
      builder: (_, __) => const ReferralScreen(),
    ),
    GoRoute(
      path: RouteNames.customerProfile,
      builder: (_, __) => const CustomerProfileScreen(),
    ),
    GoRoute(
      path: RouteNames.editProfile,
      builder: (_, __) => const EditProfileScreen(),
    ),
    GoRoute(
      path: RouteNames.savedAddresses,
      builder: (_, __) => const SavedAddressesScreen(),
    ),
    GoRoute(
      path: RouteNames.bookingHistory,
      builder: (_, __) => const BookingHistoryScreen(),
    ),
    GoRoute(
      path: RouteNames.notifications,
      builder: (_, __) => const NotificationsScreen(),
    ),
    GoRoute(
      path: RouteNames.helpCenter,
      builder: (_, __) => const HelpCenterScreen(),
    ),
    GoRoute(
      path: RouteNames.chat,
      builder: (_, state) {
        final bookingId = state.uri.queryParameters['bookingId'] ?? '';
        return ChatScreen(bookingId: bookingId);
      },
    ),
    GoRoute(
      path: RouteNames.rating,
      builder: (_, state) {
        final bookingId = state.uri.queryParameters['bookingId'] ?? '';
        final workerId = state.uri.queryParameters['workerId'] ?? '';
        return RatingScreen(bookingId: bookingId, workerId: workerId);
      },
    ),
    GoRoute(
      path: RouteNames.workerHome,
      builder: (_, __) => const WorkerHomeScreen(),
    ),
    GoRoute(
      path: RouteNames.jobDetail,
      builder: (_, state) {
        final jobId = state.uri.queryParameters['id'] ?? '';
        return JobDetailScreen(jobId: jobId);
      },
    ),
    GoRoute(
      path: RouteNames.activeJob,
      builder: (_, state) {
        final jobId = state.uri.queryParameters['id'] ?? '';
        return ActiveJobScreen(jobId: jobId);
      },
    ),
    GoRoute(
      path: RouteNames.jobHistory,
      builder: (_, __) => const JobHistoryScreen(),
    ),
    GoRoute(
      path: RouteNames.workerEarnings,
      builder: (_, __) => const WorkerEarningsScreen(),
    ),
    GoRoute(
      path: RouteNames.workerProfile,
      builder: (_, __) => const WorkerProfileScreen(),
    ),
  ],
);
