import 'order_decorator.dart';

class GiftWrapDecorator extends OrderDecorator {
  GiftWrapDecorator(super.wrapped);

  static const int fee = 15000;

  @override
  String get description => '${wrapped.description}, sovg\'a qadoq';

  @override
  int get price => wrapped.price + fee;
}