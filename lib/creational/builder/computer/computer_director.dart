import 'computer.dart';
import 'computer_builder.dart';

class ComputerDirector {
  ComputerBuilder? _builder;

  void setBuilder(ComputerBuilder builder) => _builder = builder;

  Computer buildComputer() {
    final builder = _builder!;
    builder.createComputer().addCpu().addRam();
    return builder.getComputer();
  }
}