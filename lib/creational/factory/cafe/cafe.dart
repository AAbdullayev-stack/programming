import '../../../core/output_log.dart';
import 'drink.dart';

abstract class Cafe {
  Drink createDrink();

  void order() {
    final drink = createDrink();
    emit('Buyurtma tayyor: ${drink.name}');
  }
}