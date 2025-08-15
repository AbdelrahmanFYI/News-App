import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/news_bloc.dart';
import '../bloc/news_event.dart';
import '../bloc/news_state.dart';
import '../widgets/article_card.dart';
import '../widgets/search_delegate.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<NewsBloc, NewsState>(
          builder: (context, state) {
            if (state is NewsLoaded && state.isSearchResult) {
              return const Text('Search Results');
            }
            return const Text('Top Headlines');
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () async {
              final result = await showSearch(
                context: context,
                delegate: ArticleSearchDelegate(),
              );
              if (result != null && result.isNotEmpty) {
                context.read<NewsBloc>().add(SearchNewsArticles(result));
              }
            },
          ),
          BlocBuilder<NewsBloc, NewsState>(
            builder: (context, state) {
              if (state is NewsLoaded && state.isSearchResult) {
                return IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    context.read<NewsBloc>().add(LoadTopHeadlines());
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is NewsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    'Error: ${state.message}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<NewsBloc>().add(LoadTopHeadlines());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is NewsLoaded) {
            if (state.articles.isEmpty) {
              return const Center(
                child: Text(
                  'No articles found',
                  style: TextStyle(fontSize: 16),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<NewsBloc>().add(RefreshNews());
                // Wait for the bloc to process the event
                await Future.delayed(const Duration(milliseconds: 500));
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: state.articles.length,
                itemBuilder: (context, index) {
                  return ArticleCard(article: state.articles[index]);
                },
              ),
            );
          }

          return const Center(child: Text('Welcome to Clean News!'));
        },
      ),
    );
  }
}