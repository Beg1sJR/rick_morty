import 'package:rick_morty/features/main/data/model/results.dart';

abstract interface class CharactersLocalRepository {
  Future<void> cacheCharacters(List<ResultsModel> characters);
  Future<List<ResultsModel>> getCachedCharacters();
}
