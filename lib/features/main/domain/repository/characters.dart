import 'package:rick_morty/features/main/data/model/characters.dart';

abstract interface class CharactersRepository {
  Future<CharactersModel> getCharacters({int page = 1});
}
