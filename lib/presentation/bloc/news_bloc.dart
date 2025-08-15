import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/usecase/usecase.dart';
import '../../domain/usecases/get_top_headlines.dart';
import '../../domain/usecases/search_articles.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final GetTopHeadlines getTopHeadlines;
  final SearchArticles searchArticles;

  NewsBloc(this.getTopHeadlines, this.searchArticles) : super(NewsInitial()) {
    on<LoadTopHeadlines>(_onLoadTopHeadlines);
    on<SearchNewsArticles>(_onSearchNewsArticles);
    on<RefreshNews>(_onRefreshNews);

    // Load top headlines on initialization
    add(LoadTopHeadlines());
  }

  Future<void> _onLoadTopHeadlines(LoadTopHeadlines event,
      Emitter<NewsState> emit,) async {
    emit(NewsLoading());
    final result = await getTopHeadlines(NoParams());
    result.fold(
          (failure) => emit(NewsError(failure.message)),
          (articles) => emit(NewsLoaded(articles)),
    );
  }

  Future<void> _onSearchNewsArticles(SearchNewsArticles event,
      Emitter<NewsState> emit,) async {
    emit(NewsLoading());
    final result = await searchArticles(SearchParams(query: event.query));
    result.fold(
          (failure) => emit(NewsError(failure.message)),
          (articles) => emit(NewsLoaded(articles, isSearchResult: true)),
    );
  }

  Future<void> _onRefreshNews(RefreshNews event,
      Emitter<NewsState> emit,) async {
    final currentState = state;
    if (currentState is NewsLoaded && currentState.isSearchResult) {
      // Don't refresh search results
      return;
    }
    add(LoadTopHeadlines());
  }
}