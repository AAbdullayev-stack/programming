import '../../core/output_log.dart';
import 'file_system.dart';

class Folder implements FileSystem {
  Folder(this.name);

  @override
  final String name;

  final List<FileSystem> _items = [];

  int get itemCount => _items.length;

  Folder add(FileSystem item) {
    _items.add(item);
    return this;
  }

  bool remove(FileSystem item) => _items.remove(item);

  @override
  void display(int level) {
    emit('${'  ' * level}[+] $name');
    for (final item in _items) {
      item.display(level + 1);
    }
  }
}