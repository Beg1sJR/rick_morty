import 'package:hive/hive.dart';
import 'package:rick_morty/features/favorites/domain/entity/character.dart';
import 'package:rick_morty/features/favorites/domain/repository/favorites.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final Box<CharacterEntity> favoritesBox;

  FavoritesRepositoryImpl({required this.favoritesBox});

  @override
  Future<void> addCharacter(CharacterEntity character) async {
    await favoritesBox.put(character.id, character);
  }

  @override
  List<CharacterEntity> getCharacters() {
    return favoritesBox.values.toList();
  }

  @override
  Future<void> removeCharacters(int id) async {
    await favoritesBox.delete(id);
  }
}
