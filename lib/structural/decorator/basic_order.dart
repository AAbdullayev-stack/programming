import 'order.dart';

class BasicOrder implements Order {
  @override
  String get description => 'Standart buyurtma';

  @override
  int get price => 100000;
}