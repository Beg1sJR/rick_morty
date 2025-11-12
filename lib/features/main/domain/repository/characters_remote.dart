import 'package:rick_morty/features/main/data/model/characters.dart';

abstract interface class CharactersRemoteRepository {
  Future<CharactersModel> getCharacters(int page);
}
