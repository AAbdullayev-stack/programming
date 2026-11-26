import '../../../core/output_log.dart';
import 'character_factory.dart';
import 'game_character.dart';

void runCharacterPrototype() {
  final original = GameCharacter(10, 'Jef', 99, 'Bazuka');
  final factory = CharacterFactory(original);

  final archer = factory.cloneCharacter()
    ..name = 'Ben'
    ..level = 23
    ..weapon = 'Kamon';

  final rogue = factory.cloneCharacter()
    ..name = 'Maks'
    ..level = 11
    ..weapon = 'Pichoq';

  emit(original.toString());
  emit(archer.toString());
  emit(rogue.toString());
  emit('Asl va nusxa bir xil obyektmi: ${identical(original, archer)}');
}