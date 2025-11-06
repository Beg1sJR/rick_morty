import 'package:dio/dio.dart';
import 'package:rick_morty/core/constants/data.dart';
import 'package:rick_morty/features/main/data/model/characters.dart';

class CharactersData {
  final Dio dio;

  CharactersData({required this.dio});

  Future<CharactersModel> getCharacters({int page = 1}) async {
    final response = await dio.get(
      '${DataConstants.baseURl}/character',
      queryParameters: {'page': page},
    );

    final responseData = response.data;
    final charactersDetails = CharactersModel.fromMap(
      responseData as Map<String, dynamic>,
    );

    return charactersDetails;
  }
}
