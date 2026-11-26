import '../../core/output_log.dart';
import 'developer.dart';

class CppDeveloper implements Developer {
  @override
  String get language => 'C++';

  @override
  void writeCode() => emit('$language dasturchi kod yozmoqda');
}