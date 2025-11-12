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

    _scrollController.addListener(_onScroll);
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
      appBar: AppBar(title: const Text('Main Page'), centerTitle: true),
      body: RefreshIndicator(
        onRefresh: () async {
          _reloadPage(context);
        },
        child: BlocBuilder<CharactersBloc, CharactersState>(
          builder: (context, state) {
            if (state.error != null && state.characters.isEmpty) {
              return ErrorState(
                error: state.error!,
                onRetry: () {
                  _reloadPage(context);
                },
              );
            }

            if (state.isLoading && state.characters.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            final characters = state.characters;

            return ListView.builder(
              controller: _scrollController,
              itemCount: characters.length + (state.hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < characters.length) {
                  return CharactersCard(resultsModel: characters[index]);
                } else {
                  return const CardShimmer();
                }
              },
            );
          },
        ),
      ),
    );
  }

  void _reloadPage(BuildContext context) {
    context.read<CharactersBloc>().add(LoadCharacters());
  }
}
