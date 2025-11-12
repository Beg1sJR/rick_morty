import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/core/cache/cache_manager.dart';
import 'package:rick_morty/features/favorites/presentation/logic/bloc/favorites_bloc.dart';

class FavoritesCard extends StatelessWidget {
  final int id;
  final String image;
  final String name;
  final String status;
  final String species;
  final String gender;

  const FavoritesCard({
    super.key,
    required this.id,
    required this.image,
    required this.status,
    required this.species,
    required this.gender,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
              cacheManager: customCacheManager,
              imageUrl: image,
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
              useOldImageOnUrlChange: true,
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
                    Expanded(
                      child: Text(
                        name,
                        style: theme.textTheme.titleMedium,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        context.read<FavoritesBloc>().add(RemoveFavorites(id));
                      },
                      icon: Icon(Icons.favorite, color: Colors.red),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Status: $status', style: theme.textTheme.bodyMedium),
                Text('Species: $species', style: theme.textTheme.bodyMedium),
                Text('Gender: $gender', style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
