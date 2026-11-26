import 'cms.dart';

class Website {
  String? name;
  Cms? cms;
  int? price;

  @override
  String toString() =>
      'Sayt {nomi: $name, CMS: ${cms?.name}, narxi: $price USD}';
}