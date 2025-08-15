import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import '../../data/datasources/news_remote_datasource.dart';
import '../../data/repositories/news_repository_impl.dart';
import '../../domain/repositories/news_repository.dart';
import '../../domain/usecases/get_top_headlines.dart';
import '../../domain/usecases/search_articles.dart';
import '../../presentation/bloc/news_bloc.dart';

class DependencyInjection {
  static final GetIt _getIt = GetIt.instance;

  static GetIt get getIt => _getIt;

  static void init() {
    // External dependencies
    _getIt.registerLazySingleton<Dio>(() => Dio());

    // Data sources
    _getIt.registerLazySingleton<NewsRemoteDataSource>(
          () => NewsRemoteDataSourceImpl(_getIt()),
    );

    // Repositories
    _getIt.registerLazySingleton<NewsRepository>(
          () => NewsRepositoryImpl(_getIt()),
    );

    // Use cases
    _getIt.registerLazySingleton(() => GetTopHeadlines(_getIt()));
    _getIt.registerLazySingleton(() => SearchArticles(_getIt()));

    // BLoCs
    _getIt.registerFactory(() => NewsBloc(_getIt(), _getIt()));
  }
}