import 'package:hive/hive.dart';

part 'character.g.dart';

@HiveType(typeId: 0)
class CharacterEntity {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String image;
  @HiveField(2)
  final String name;
  @HiveField(3)
  final String status;
  @HiveField(4)
  final String species;
  @HiveField(5)
  final String gender;

  CharacterEntity({
    required this.id,
    required this.image,
    required this.name,
    required this.status,
    required this.species,
    required this.gender,
  });
}
