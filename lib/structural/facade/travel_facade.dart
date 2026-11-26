import 'flight_booking.dart';
import 'hotel_booking.dart';
import 'payment.dart';

class TravelFacade {
  final FlightBooking _flights = FlightBooking();
  final HotelBooking _hotels = HotelBooking();
  final Payment _payments = Payment();

  void bookTrip({
    required String city,
    required String hotel,
    required int amount,
  }) {
    _flights.reserve(city);
    _hotels.reserve(hotel);
    _payments.charge(amount);
  }

  void cancelTrip({
    required String city,
    required String hotel,
    required int amount,
  }) {
    _flights.cancel(city);
    _hotels.cancel(hotel);
    _payments.refund(amount);
  }
}