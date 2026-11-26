import '../../core/output_log.dart';

class FlightBooking {
  void reserve(String city) => emit('Aviachipta band qilindi -> $city');

  void cancel(String city) => emit('Aviachipta bekor qilindi -> $city');
}