import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../core/usecase/usecase.dart';
import '../entities/article.dart';
import '../repositories/news_repository.dart';

class SearchArticles implements UseCase<List<Article>, SearchParams> {
  final NewsRepository repository;

  SearchArticles(this.repository);

  @override
  Future<Either<Failure, List<Article>>> call(SearchParams params) async {
    return await repository.searchArticles(params.query);
  }
}

class SearchParams {
  final String query;

  const SearchParams({required this.query});
}