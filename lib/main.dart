import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:rick_morty/core/cubit/cubit/settings_cubit.dart';
import 'package:rick_morty/core/router/router.dart';
import 'package:rick_morty/core/theme/theme.dart';
import 'package:rick_morty/features/favorites/domain/entity/character.dart';
import 'package:rick_morty/features/favorites/presentation/logic/bloc/favorites_bloc.dart';
import 'package:rick_morty/features/main/domain/entity/cached_character.dart';
import 'package:rick_morty/features/main/presentation/logic/bloc/characters_bloc.dart';
import 'package:rick_morty/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(CharacterEntityAdapter());
  Hive.registerAdapter(CachedCharacterAdapter());
  await dotenv.load();
  await setupLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final routerRepository = getIt<AppRouter>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<SettingsCubit>()),
        BlocProvider(
          create: (context) => getIt<CharactersBloc>()..add(LoadCharacters()),
        ),
        BlocProvider(
          create: (context) => getIt<FavoritesBloc>()..add(LoadFavorites()),
        ),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: state.brightness == Brightness.dark ? darkTheme : lightTheme,
            routerConfig: routerRepository.router,
          );
        },
      ),
    );
  }
}
