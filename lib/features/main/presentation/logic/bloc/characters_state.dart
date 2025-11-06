part of 'characters_bloc.dart';

sealed class CharactersState extends Equatable {
  const CharactersState();

  @override
  List<Object> get props => [];
}

final class CharactersInitial extends CharactersState {}

final class CharactersLoading extends CharactersState {}

final class CharactersLoadingMore extends CharactersState {
  final List<ResultsModel> characters;

  const CharactersLoadingMore({required this.characters});

  @override
  List<Object> get props => [characters];
}

final class CharactersLoaded extends CharactersState {
  final List<ResultsModel> characters;
  final bool hasMore;

  const CharactersLoaded({required this.characters, required this.hasMore});

  @override
  List<Object> get props => [characters, hasMore];
}

final class CharactersError extends CharactersState {
  final String error;

  const CharactersError({required this.error});

  @override
  List<Object> get props => [error];
}
