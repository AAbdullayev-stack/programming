import 'type_of_product/knight.dart';
import 'type_of_product/mag.dart';

abstract class UniteFactory {
  Mag createMag();
  Knight createKnight();
}