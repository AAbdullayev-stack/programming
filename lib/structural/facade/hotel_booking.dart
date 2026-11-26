import '../../core/output_log.dart';

class HotelBooking {
  void reserve(String hotel) => emit('Mehmonxona band qilindi -> $hotel');

  void cancel(String hotel) => emit('Mehmonxona bekor qilindi -> $hotel');
}