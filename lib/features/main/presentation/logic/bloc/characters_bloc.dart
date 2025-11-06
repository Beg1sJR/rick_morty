import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rick_morty/features/main/data/model/results.dart';
import 'package:rick_morty/features/main/domain/repository/characters.dart';

part 'characters_event.dart';
part 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  final CharactersRepository charactersRepository;

  int _currentPage = 1;
  bool _hasMore = true;
  List<ResultsModel> _allCharacters = [];

  CharactersBloc(this.charactersRepository) : super(CharactersInitial()) {
    on<LoadCharacters>(_onLoadCharacters);
    on<LoadNextPage>(_onLoadNextPage);
  }

  FutureOr<void> _onLoadCharacters(event, emit) async {
    emit(CharactersLoading());
    try {
      _currentPage = 1;
      _hasMore = true;
      _allCharacters.clear();
      final characters = await charactersRepository.getCharacters(
        page: _currentPage,
      );
      _allCharacters = characters.results ?? [];

      if (characters.info == null) {
        _hasMore = false;
        emit(CharactersLoaded(characters: _allCharacters, hasMore: false));
        return;
      }

      emit(
        CharactersLoaded(
          characters: _allCharacters,
          hasMore: characters.info?.next != null,
        ),
      );
    } catch (e) {
      _hasMore = false;
      emit(CharactersError(error: e.toString()));
    }
  }

  FutureOr<void> _onLoadNextPage(event, emit) async {
    if (!_hasMore || state is CharactersLoadingMore) return;

    emit(CharactersLoadingMore(characters: _allCharacters));

    try {
      _currentPage++;
      log(_currentPage.toString());

      final characters = await charactersRepository.getCharacters(
        page: _currentPage,
      );

      _allCharacters.addAll(characters.results ?? []);
      _hasMore = characters.info?.next != null;

      emit(CharactersLoaded(characters: _allCharacters, hasMore: _hasMore));
    } catch (e) {
      _hasMore = false;
      emit(CharactersError(error: e.toString()));
    }
  }
}
