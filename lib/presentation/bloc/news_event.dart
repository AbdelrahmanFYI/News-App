abstract class NewsEvent {}

class LoadTopHeadlines extends NewsEvent {}

class SearchNewsArticles extends NewsEvent {
  final String query;
  SearchNewsArticles(this.query);
}

class RefreshNews extends NewsEvent {}