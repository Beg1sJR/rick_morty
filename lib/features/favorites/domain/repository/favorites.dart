import 'package:rick_morty/features/favorites/domain/entity/character.dart';

abstract interface class FavoritesRepository {
  Future<void> addCharacter(CharacterEntity character);
  List<CharacterEntity> getCharacters();
  Future<void> removeCharacters(int id);
}
