import '../../core/output_log.dart';
import 'developer.dart';

abstract class Game {
  Game(this.developer);

  final Developer developer;

  String get title;

  void develop() {
    emit('"$title" o\'yini ishlab chiqilmoqda (${developer.language})');
    developer.writeCode();
  }
}