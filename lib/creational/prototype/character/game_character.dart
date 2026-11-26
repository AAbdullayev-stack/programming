import 'copyable.dart';

class GameCharacter implements Copyable {
  GameCharacter(this.id, this.name, this.level, this.weapon);

  int id;
  String name;
  int level;
  String weapon;

  @override
  GameCharacter clone() => GameCharacter(id, name, level, weapon);

  @override
  String toString() => '#$id | $name | daraja: $level | qurol: $weapon';
}