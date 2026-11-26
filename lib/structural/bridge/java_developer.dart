import '../../core/output_log.dart';
import 'developer.dart';

class JavaDeveloper implements Developer {
  @override
  String get language => 'Java';

  @override
  void writeCode() => emit('$language dasturchi kod yozmoqda');
}