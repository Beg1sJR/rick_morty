import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/favorites/domain/entity/character.dart';
import 'package:rick_morty/features/favorites/presentation/logic/bloc/favorites_bloc.dart';
import 'package:rick_morty/features/main/data/model/results.dart';

class CharactersCard extends StatelessWidget {
  final ResultsModel resultsModel;
  const CharactersCard({super.key, required this.resultsModel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    bool isFavorite = false;

    return BlocBuilder<FavoritesBloc, FavoritesState>(
      builder: (context, state) {
        if (state is FavoritesLoaded) {
          isFavorite = state.favorites.any(
            (item) => item.id == resultsModel.id,
          );
        }
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: theme.colorScheme.secondary,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  imageUrl: resultsModel.image ?? '',
                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) => Container(
                    color: theme.colorScheme.tertiary,
                    height: 200,
                    child: const Icon(Icons.image_not_supported),
                  ),
                  fit: BoxFit.cover,
                  height: 200,
                  width: double.infinity,
                  fadeInDuration: Duration(milliseconds: 0),
                  fadeOutDuration: Duration(milliseconds: 0),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          resultsModel.name ?? 'No Data',
                          style: theme.textTheme.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        IconButton(
                          onPressed: () {
                            log(
                              resultsModel.image ??
                                  'No IIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIIII',
                            );

                            final entity = CharacterEntity(
                              id: resultsModel.id ?? 0,
                              image: resultsModel.image ?? 'No data',
                              name: resultsModel.name ?? 'No Data',
                              status: resultsModel.status ?? 'No Data',
                              species: resultsModel.species ?? 'No Data',
                              gender: resultsModel.gender ?? 'No Data',
                            );
                            isFavorite
                                ? context.read<FavoritesBloc>().add(
                                    RemoveFavorites(resultsModel.id ?? 0),
                                  )
                                : context.read<FavoritesBloc>().add(
                                    AddFavorites(entity),
                                  );
                          },
                          icon: isFavorite
                              ? Icon(Icons.favorite, color: Colors.red)
                              : Icon(Icons.favorite_border),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Status: ${resultsModel.status ?? 'No Data'}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    Text(
                      'Species: ${resultsModel.species ?? 'No Data'}',
                      style: theme.textTheme.bodyMedium,
                    ),
                    Text(
                      'Gender: ${resultsModel.gender ?? 'No Data'}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
