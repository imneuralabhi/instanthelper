import 'dart:math';
import '../data/dummy_data.dart';

class ApiService {
  static const bool useDummyData = true;
  static const String baseUrl = 'https://api.pronto.com';

  static Future<List<ServiceModel>> getServices(String category) async {
    if (useDummyData) {
      await Future.delayed(const Duration(milliseconds: 500));
      if (category == 'All') {
        return kServices;
      }
      return kServices.where((s) => s.category == category).toList();
    }
    return [];
  }

  static Future<List<BookingModel>> getBookings() async {
    if (useDummyData) {
      await Future.delayed(const Duration(milliseconds: 500));
      return kBookings;
    }
    return [];
  }

  static Future<BookingModel?> confirmBooking({
    required String serviceId,
    required String date,
    required String time,
    required String paymentMethod,
    required double amount,
  }) async {
    if (useDummyData) {
      await Future.delayed(const Duration(seconds: 1));
      final random = Random();
      final bookingId = 'BK${100 + random.nextInt(900)}';
      return BookingModel(
        id: bookingId,
        serviceName: 'Service #$serviceId',
        category: 'General',
        date: date,
        time: time,
        status: 'Upcoming',
        price: amount,
        icon: Icons.check_circle,
      );
    }
    return null;
  }

  static Future<List<AddressModel>> getAddresses() async {
    if (useDummyData) {
      await Future.delayed(const Duration(milliseconds: 300));
      return kAddresses;
    }
    return [];
  }
}