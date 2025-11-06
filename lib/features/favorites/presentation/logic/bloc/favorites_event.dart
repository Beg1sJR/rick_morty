part of 'favorites_bloc.dart';

sealed class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object> get props => [];
}

class LoadFavorites extends FavoritesEvent {}

class AddFavorites extends FavoritesEvent {
  final CharacterEntity character;

  const AddFavorites(this.character);

  @override
  List<Object> get props => [character];
}

class RemoveFavorites extends FavoritesEvent {
  final int id;

  const RemoveFavorites(this.id);

  @override
  List<Object> get props => [id];
}
