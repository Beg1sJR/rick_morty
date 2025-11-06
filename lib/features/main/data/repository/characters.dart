import 'package:hive/hive.dart';
import 'package:rick_morty/features/main/data/data_source/characters.dart';
import 'package:rick_morty/features/main/data/model/characters.dart';
import 'package:rick_morty/features/main/data/model/results.dart';
import 'package:rick_morty/features/main/domain/entity/cached_character.dart';
import 'package:rick_morty/features/main/domain/repository/characters.dart';

class CharactersRepositoryImpl implements CharactersRepository {
  final CharactersData charactersData;
  final Box<CachedCharacterEntity> cacheBox;

  CharactersRepositoryImpl({
    required this.cacheBox,
    required this.charactersData,
  });

  @override
  Future<CharactersModel> getCharacters({int page = 1}) async {
    try {
      final CharactersModel characters = await charactersData.getCharacters();

      if (page == 1) {
        await _cacheCharacters(characters);
      }

      return characters;
    } catch (e) {
      if (page == 1 && cacheBox.isNotEmpty) {
        final cached = cacheBox.values
            .map(
              (cache) => ResultsModel(
                id: cache.id,
                name: cache.name,
                image: cache.image,
                status: cache.status,
                species: cache.species,
                gender: cache.gender,
              ),
            )
            .toList();

        return CharactersModel(results: cached, info: null);
      }
      rethrow;
    }
  }

  Future<void> _cacheCharacters(CharactersModel model) async {
    await cacheBox.clear();
    for (final result in model.results ?? []) {
      await cacheBox.put(
        result.id,
        CachedCharacterEntity(
          id: result.id ?? 0,
          name: result.name ?? '',
          image: result.image ?? '',
          status: result.status ?? '',
          species: result.species ?? '',
          gender: result.gender ?? '',
        ),
      );
    }
  }
}
