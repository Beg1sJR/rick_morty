import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/main/data/model/results.dart';
import 'package:rick_morty/features/main/domain/repository/characters.dart';

part 'characters_event.dart';
part 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final CharactersRepository repository;

  CharactersBloc(this.repository) : super(const CharactersState()) {
    on<LoadCharacters>(_onLoadCharacters);
    on<LoadNextPage>(_onLoadNextPage);
  }

  Future<void> _onLoadCharacters(
    LoadCharacters event,
    Emitter<CharactersState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final response = await repository.getCharacters(1);
      emit(
        state.copyWith(
          characters: response.results ?? [],
          currentPage: 1,
          hasMore: response.info?.next != null,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onLoadNextPage(
    LoadNextPage event,
    Emitter<CharactersState> emit,
  ) async {
    if (state.isLoading || !state.hasMore) return;

    emit(state.copyWith(isLoading: true, error: null));

    try {
      final nextPage = state.currentPage + 1;
      final response = await repository.getCharacters(nextPage);

      emit(
        state.copyWith(
          characters: [...state.characters, ...?response.results],
          currentPage: nextPage,
          hasMore: response.info?.next != null,
          isLoading: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
