import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/main/presentation/logic/bloc/characters_bloc.dart';
import 'package:rick_morty/features/main/presentation/widgets/widgets.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      _onScroll();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<CharactersBloc>().add(LoadNextPage());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Main Page'), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<CharactersBloc>().add(LoadCharacters());
        },
        child: BlocBuilder<CharactersBloc, CharactersState>(
          builder: (context, state) {
            if (state is CharactersLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is CharactersLoaded || state is CharactersLoadingMore) {
              final characters = (state is CharactersLoaded)
                  ? state.characters
                  : (state as CharactersLoadingMore).characters;

              return ListView.builder(
                controller: _scrollController,
                itemCount: characters.length + 1,
                itemBuilder: (context, index) {
                  if (index == characters.length) {
                    return state is CharactersLoadingMore
                        ? const Center(child: CircularProgressIndicator())
                        : const SizedBox.shrink();
                  }
                  final result = characters[index];

                  return CharactersCard(resultsModel: result);
                },
              );
            }
            if (state is CharactersError) {
              return ErrorState(
                error: state.error,
                onRetry: () {
                  context.read<CharactersBloc>().add(LoadCharacters());
                },
              );
            }
            return Center(child: Text('Что то не так'));
          },
        ),
      ),
    );
  }
}
