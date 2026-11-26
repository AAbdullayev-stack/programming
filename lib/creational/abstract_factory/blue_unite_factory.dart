import 'product/blue_knight.dart';
import 'product/blue_mag.dart';
import 'type_of_product/knight.dart';
import 'type_of_product/mag.dart';
import 'unite_factory.dart';

class BlueUniteFactory implements UniteFactory {
  @override
  Mag createMag() => BlueMag();

  @override
  Knight createKnight() => BlueKnight();
}