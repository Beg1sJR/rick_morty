import 'package:rick_morty/features/main/data/data_source/characters.dart';
import 'package:rick_morty/features/main/data/model/characters.dart';
import 'package:rick_morty/features/main/domain/repository/characters_remote.dart';

class CharactersRemoteRepositoryImpl implements CharactersRemoteRepository {
  final CharactersData charactersData;

  CharactersRemoteRepositoryImpl({required this.charactersData});

  @override
  Future<CharactersModel> getCharacters(int page) async {
    final characters = await charactersData.getCharacters(page);
    return characters;
  }
}
