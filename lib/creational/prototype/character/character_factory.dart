import 'game_character.dart';

class CharacterFactory {
  CharacterFactory(this.prototype);

  GameCharacter prototype;

  void setPrototype(GameCharacter character) => prototype = character;

  GameCharacter cloneCharacter() => prototype.clone();
}