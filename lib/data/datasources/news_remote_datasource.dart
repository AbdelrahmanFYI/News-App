import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/article_model.dart';

abstract class NewsRemoteDataSource {
  Future<List<ArticleModel>> getTopHeadlines();
  Future<List<ArticleModel>> searchArticles(String query);
}

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final Dio dio;

  NewsRemoteDataSourceImpl(this.dio) {
    dio.options.baseUrl = AppConstants.newsApiBaseUrl;
    dio.options.connectTimeout = const Duration(seconds: 5);
    dio.options.receiveTimeout = const Duration(seconds: 3);
  }

  @override
  Future<List<ArticleModel>> getTopHeadlines() async {
    try {
      final response = await dio.get(
        AppConstants.topHeadlinesEndpoint,
        queryParameters: {
          'country': AppConstants.defaultCountry,
          'apiKey': AppConstants.newsApiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> articles = response.data['articles'] ?? [];
        return articles.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to load top headlines');
      }
    } on DioException catch (e) {
      throw NetworkException(_mapDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<ArticleModel>> searchArticles(String query) async {
    try {
      final response = await dio.get(
        AppConstants.everythingEndpoint,
        queryParameters: {
          'q': query,
          'sortBy': 'publishedAt',
          'apiKey': AppConstants.newsApiKey,
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> articles = response.data['articles'] ?? [];
        return articles.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to search articles');
      }
    } on DioException catch (e) {
      throw NetworkException(_mapDioError(e));
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  String _mapDioError(DioException error) {
    if (error.response?.statusCode == 401) {
      return 'Unauthorized: Please check your API key';
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';
      case DioExceptionType.sendTimeout:
        return 'Send timeout';
      case DioExceptionType.receiveTimeout:
        return 'Receive timeout';
      case DioExceptionType.badResponse:
        return 'Bad response: ${error.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      case DioExceptionType.connectionError:
        return 'Connection error';
      default:
        return 'Unknown error occurred';
    }
  }
}