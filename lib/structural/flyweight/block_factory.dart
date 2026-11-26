import 'block_type.dart';

class BlockFactory {
  BlockFactory._();

  static const Map<String, (String, String)> _definitions = {
    'Grass': ('grass.png', 'Yashil'),
    'Stone': ('stone.png', 'Kulrang'),
    'Dirt': ('dirt.png', 'Jigarrang'),
    'Water': ('water.png', "Ko'k"),
  };

  static final Map<String, BlockType> _types = {};

  static BlockType getBlockType(String name) {
    final cached = _types[name];
    if (cached != null) return cached;

    final definition = _definitions[name];
    if (definition == null) {
      throw ArgumentError('Noma\'lum blok turi: $name');
    }

    final created = BlockType(name, definition.$1, definition.$2);
    _types[name] = created;
    return created;
  }

  static int get typeCount => _types.length;

  static void clear() => _types.clear();
}