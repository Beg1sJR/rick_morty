import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:rick_morty/core/cubit/cubit/settings_cubit.dart';
import 'package:rick_morty/core/router/router.dart';
import 'package:rick_morty/features/favorites/data/repository/favorites.dart';
import 'package:rick_morty/features/favorites/domain/entity/character.dart';
import 'package:rick_morty/features/favorites/domain/repository/favorites.dart';
import 'package:rick_morty/features/favorites/presentation/logic/bloc/favorites_bloc.dart';
import 'package:rick_morty/features/main/data/data_source/characters.dart';
import 'package:rick_morty/features/main/data/repository/characters.dart';
import 'package:rick_morty/features/main/data/repository/characters_local.dart';
import 'package:rick_morty/features/main/data/repository/characters_remote.dart';
import 'package:rick_morty/features/main/domain/entity/cached_character.dart';
import 'package:rick_morty/features/main/domain/repository/characters.dart';
import 'package:rick_morty/features/main/domain/repository/characters_local.dart';
import 'package:rick_morty/features/main/domain/repository/characters_remote.dart';
import 'package:rick_morty/features/main/presentation/logic/bloc/characters_bloc.dart';
import 'package:rick_morty/features/settings/data/repository/settings.dart';
import 'package:rick_morty/features/settings/domain/repository/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker_bloc_logger/talker_bloc_logger_observer.dart';
import 'package:talker_bloc_logger/talker_bloc_logger_settings.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
import 'package:talker_flutter/talker_flutter.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupLocator() async {
  final talker = TalkerFlutter.init();
  final dio = Dio();

  talker.verbose('Talker initialized');
  getIt.registerSingleton<Talker>(talker);
  getIt.registerSingleton<Dio>(dio);
  final sharedPreferences = await SharedPreferences.getInstance();

  Bloc.observer = TalkerBlocObserver(
    talker: getIt<Talker>(),
    settings: const TalkerBlocLoggerSettings(
      printEventFullData: false,
      printStateFullData: false,
      printCreations: false,
      printClosings: false,
      printTransitions: false,
      printChanges: true,
    ),
  );
  log('bloc talker launched');

  dio.interceptors.add(
    TalkerDioLogger(
      talker: getIt<Talker>(),
      settings: const TalkerDioLoggerSettings(
        printRequestData: false,
        printRequestHeaders: false,
        printResponseData: false,
        printResponseHeaders: false,
      ),
    ),
  );
  log('dio talker launched');

  //router
  getIt.registerSingleton<AppRouter>(AppRouter());
  log('AppRouter registered');

  //shared preferences
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  log('shared preferences registered');

  // Hive favorites
  final favoritesBox = await Hive.openBox<CharacterEntity>('favorites');

  getIt.registerSingleton<Box<CharacterEntity>>(favoritesBox);
  log('hive favorites box registered');

  final cachedCharacterBox = await Hive.openBox<CachedCharacterEntity>(
    'cached',
  );

  getIt.registerSingleton<Box<CachedCharacterEntity>>(cachedCharacterBox);
  log('hive cached character box registered');

  //data source
  getIt.registerLazySingleton<CharactersData>(
    () => CharactersData(dio: getIt<Dio>()),
  );
  log('character data registered');

  //repo
  getIt.registerLazySingleton<CharactersRepository>(
    () => CharactersRepositoryImpl(
      remote: getIt<CharactersRemoteRepository>(),
      local: getIt<CharactersLocalRepository>(),
    ),
  );
  log('character repository registered');

  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(favoritesBox: getIt<Box<CharacterEntity>>()),
  );
  log('favorites repository registered');

  getIt.registerSingleton<SettingsRepository>(
    SettingsRepositoryImpl(sharedPreferences: getIt<SharedPreferences>()),
  );
  log('settings repo registered');

  getIt.registerLazySingleton<CharactersRemoteRepository>(
    () =>
        CharactersRemoteRepositoryImpl(charactersData: getIt<CharactersData>()),
  );
  log('characters remote repo registered');

  getIt.registerLazySingleton<CharactersLocalRepository>(
    () =>
        CharactersLocalRepositoryImpl(box: getIt<Box<CachedCharacterEntity>>()),
  );
  log('characters remote repo registered');

  //bloc
  getIt.registerLazySingleton<CharactersBloc>(
    () => CharactersBloc(getIt<CharactersRepository>()),
  );
  log('character bloc registered');

  getIt.registerLazySingleton<FavoritesBloc>(
    () => FavoritesBloc(getIt<FavoritesRepository>()),
  );
  log('favorites bloc registered');

  //cubit

  getIt.registerSingleton<SettingsCubit>(
    SettingsCubit(getIt<SettingsRepository>()),
  );
  log('settings cubit registered');
}
