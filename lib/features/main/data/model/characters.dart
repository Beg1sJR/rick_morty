// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:rick_morty/features/main/data/model/info.dart';
import 'package:rick_morty/features/main/data/model/results.dart';

class CharactersModel extends Equatable {
  final InfoModel? info;
  final List<ResultsModel>? results;
  const CharactersModel({this.info, this.results});

  CharactersModel copyWith({InfoModel? info, List<ResultsModel>? results}) {
    return CharactersModel(
      info: info ?? this.info,
      results: results ?? this.results,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'info': info?.toMap(),
      'results': results?.map((x) => x.toMap()).toList(),
    };
  }

  factory CharactersModel.fromMap(Map<String, dynamic> map) {
    return CharactersModel(
      info: map['info'] != null
          ? InfoModel.fromMap(map['info'] as Map<String, dynamic>)
          : null,
      results: map['results'] != null
          ? List<ResultsModel>.from(
              (map['results'] as List<dynamic>).map(
                (x) => ResultsModel.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory CharactersModel.fromJson(String source) =>
      CharactersModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [info, results];
}
