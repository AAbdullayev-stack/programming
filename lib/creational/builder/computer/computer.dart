import 'cpu.dart';

class Computer {
  Cpu? cpu;
  int? ram;

  @override
  String toString() => 'Kompyuter {protsessor: ${cpu?.name}, RAM: $ram GB}';
}