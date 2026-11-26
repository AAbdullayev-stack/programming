import 'block_type.dart';

class Block {
  Block(this.x, this.y, this.z, this.type);

  final int x;
  final int y;
  final int z;
  final BlockType type;

  @override
  String toString() =>
      'Blok ($x, $y, $z) -> ${type.name} | tekstura: ${type.texture} | rang: ${type.color}';
}