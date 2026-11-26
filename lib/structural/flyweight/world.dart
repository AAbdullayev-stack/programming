import '../../core/output_log.dart';
import 'block.dart';
import 'block_factory.dart';

class World {
  final List<Block> _blocks = [];

  List<Block> get blocks => List.unmodifiable(_blocks);

  int get blockCount => _blocks.length;

  void addBlock(int x, int y, int z, String typeName) {
    final type = BlockFactory.getBlockType(typeName);
    _blocks.add(Block(x, y, z, type));
  }

  void render() {
    for (final block in _blocks) {
      emit(block.toString());
    }
  }
}