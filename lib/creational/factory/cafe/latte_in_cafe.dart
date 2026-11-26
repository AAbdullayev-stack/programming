import 'cafe.dart';
import 'drink.dart';
import 'latte.dart';

class LatteInCafe extends Cafe {
  @override
  Drink createDrink() => Latte();
}