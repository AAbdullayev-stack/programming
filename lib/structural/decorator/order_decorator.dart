import 'order.dart';

abstract class OrderDecorator implements Order {
  OrderDecorator(this.wrapped);

  final Order wrapped;

  @override
  String get description => wrapped.description;

  @override
  int get price => wrapped.price;
}