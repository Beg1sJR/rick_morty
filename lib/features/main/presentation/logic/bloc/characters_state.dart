part of 'characters_bloc.dart';

class CharactersState extends Equatable {
  final List<ResultsModel> characters;
  final int currentPage;
  final bool hasMore;
  final bool isLoading;
  final String? error;

  const CharactersState({
    this.characters = const [],
    this.currentPage = 1,
    this.hasMore = true,
    this.isLoading = false,
    this.error,
  });

  CharactersState copyWith({
    List<ResultsModel>? characters,
    int? currentPage,
    bool? hasMore,
    bool? isLoading,
    String? error,
  }) {
    return CharactersState(
      characters: characters ?? this.characters,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
    characters,
    currentPage,
    hasMore,
    isLoading,
    error,
  ];
}
