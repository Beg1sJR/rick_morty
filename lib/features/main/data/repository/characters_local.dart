import 'package:hive/hive.dart';
import 'package:rick_morty/features/main/data/model/results.dart';
import 'package:rick_morty/features/main/domain/entity/cached_character.dart';
import 'package:rick_morty/features/main/domain/repository/characters_local.dart';

class CharactersLocalRepositoryImpl implements CharactersLocalRepository {
  final Box<CachedCharacterEntity> box;

  CharactersLocalRepositoryImpl({required this.box});

  @override
  Future<void> cacheCharacters(List<ResultsModel> characters) async {
    await box.clear();
    for (final result in characters) {
      await box.put(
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

  @override
  Future<List<ResultsModel>> getCachedCharacters() async {
    return box.values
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
  }
}
