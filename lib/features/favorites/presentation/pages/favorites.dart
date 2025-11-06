import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/favorites/presentation/logic/bloc/favorites_bloc.dart';
import 'package:rick_morty/features/favorites/presentation/widgets/widgets.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites Page'), centerTitle: true),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is FavoritesLoaded) {
            final results = state.favorites;

            if (results.isEmpty) {
              return const Center(child: Text('Избранных персонажей пока нет'));
            }

            return ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {
                final result = results[index];
                return FavoritesCard(
                  id: result.id,
                  image: result.image,
                  status: result.status,
                  species: result.species,
                  gender: result.gender,
                  name: result.name,
                );
              },
            );
          }

          if (state is FavoritesError) {
            return Center(child: Text(state.error));
          }

          return const Center(child: Text('Что-то пошло не так'));
        },
      ),
    );
  }
}
