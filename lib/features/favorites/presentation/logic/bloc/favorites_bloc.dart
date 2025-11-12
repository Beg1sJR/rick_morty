import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/favorites/domain/entity/character.dart';
import 'package:rick_morty/features/favorites/domain/repository/favorites.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final FavoritesRepository favoritesRepository;
  FavoritesBloc(this.favoritesRepository) : super(FavoritesInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<AddFavorites>(_onAddFavorites);
    on<RemoveFavorites>(_onRemoveFavorites);
  }

  FutureOr<void> _onLoadFavorites(event, emit) {
    emit(FavoritesLoading());
    try {
      final favorites = favoritesRepository.getCharacters();
      emit(FavoritesLoaded(favorites: favorites));
    } catch (e) {
      emit(FavoritesError(error: e.toString()));
    }
  }

  FutureOr<void> _onAddFavorites(
    AddFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    await favoritesRepository.addCharacter(event.character);
    final favorites = favoritesRepository.getCharacters();
    emit(FavoritesLoaded(favorites: favorites));
  }

  FutureOr<void> _onRemoveFavorites(
    RemoveFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    await favoritesRepository.removeCharacters(event.id);
    final favorites = favoritesRepository.getCharacters();
    emit(FavoritesLoaded(favorites: favorites));
  }
}
