import 'package:rick_morty/features/main/data/model/characters.dart';
import 'package:rick_morty/features/main/domain/repository/characters.dart';
import 'package:rick_morty/features/main/domain/repository/characters_local.dart';
import 'package:rick_morty/features/main/domain/repository/characters_remote.dart';

class CharactersRepositoryImpl implements CharactersRepository {
  final CharactersRemoteRepository remote;
  final CharactersLocalRepository local;

  CharactersRepositoryImpl({required this.remote, required this.local});

  @override
  Future<CharactersModel> getCharacters(int page) async {
    try {
      final characters = await remote.getCharacters(page);
      if (page == 1) await local.cacheCharacters(characters.results ?? []);
      return characters;
    } catch (_) {
      final cached = await local.getCachedCharacters();
      if (cached.isNotEmpty) {
        return CharactersModel(results: cached, info: null);
      }
      rethrow;
    }
  }
}
