import 'cafe.dart';
import 'drink.dart';
import 'tea.dart';

class TeaInCafe extends Cafe {
  @override
  Drink createDrink() => Tea();
}