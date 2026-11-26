import 'order_decorator.dart';

class ExpressDeliveryDecorator extends OrderDecorator {
  ExpressDeliveryDecorator(super.wrapped);

  static const int fee = 30000;

  @override
  String get description => '${wrapped.description}, tezkor yetkazish';

  @override
  int get price => wrapped.price + fee;
}