import '../../core/output_log.dart';
import 'file_system.dart';

class File implements FileSystem {
  File(this.name);

  @override
  final String name;

  @override
  void display(int level) => emit('${'  ' * level}- $name');
}