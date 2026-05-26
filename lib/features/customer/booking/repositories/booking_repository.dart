import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../models/booking_model.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class BookingRepository {
  Future<List<BookingModel>> getBookings() async {
    final data = await rootBundle.loadString('assets/mock/mock_bookings.json');
    final list = json.decode(data) as List;
    return list.map((j) => BookingModel.fromJson(j)).toList();
  }
  Future<BookingModel> createBooking(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(seconds: 1));
    return BookingModel(
      id: 'booking-new', bookingNumber: 'PRN-${DateTime.now().millisecondsSinceEpoch}',
      userId: 'user-001', serviceId: data['serviceId'], addressId: data['addressId'],
      baseAmount: 999, finalAmount: 999, status: 'REQUESTED',
      createdAt: DateTime.now(), updatedAt: DateTime.now(),
    );
  }
}
final bookingRepositoryProvider = Provider<BookingRepository>((ref) => BookingRepository());
