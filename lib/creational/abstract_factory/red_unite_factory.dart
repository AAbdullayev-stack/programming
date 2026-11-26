import 'product/red_knight.dart';
import 'product/red_mag.dart';
import 'type_of_product/knight.dart';
import 'type_of_product/mag.dart';
import 'unite_factory.dart';

class RedUniteFactory implements UniteFactory {
  @override
  Mag createMag() => RedMag();

  @override
  Knight createKnight() => RedKnight();
}