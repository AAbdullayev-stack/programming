import '../../../core/output_log.dart';
import 'computer_director.dart';
import 'gaming_computer.dart';
import 'simple_computer.dart';

void runComputerProgram() {
  final director = ComputerDirector();

  director.setBuilder(GamingComputer());
  emit(director.buildComputer().toString());

  director.setBuilder(SimpleComputer());
  emit(director.buildComputer().toString());
}