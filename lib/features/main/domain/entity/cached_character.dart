import 'package:hive/hive.dart';

part 'cached_character.g.dart';

@HiveType(typeId: 1)
class CachedCharacterEntity {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String image;

  @HiveField(3)
  final String status;

  @HiveField(4)
  final String species;

  @HiveField(5)
  final String gender;

  CachedCharacterEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
    required this.species,
    required this.gender,
  });
}
