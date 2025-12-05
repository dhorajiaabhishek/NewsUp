import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:new_up/domain/entity/article.dart';
import 'package:new_up/presentation/article/bloc/articles_bloc.dart';
import 'package:new_up/presentation/article/bloc/articles_state.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailPage extends StatelessWidget {
  const ArticleDetailPage({
    super.key,
    required this.articleIndex,
  });

  static const String route = '/articles/details';
  final int articleIndex;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArticlesBloc, ArticlesState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (articles) {
            if (articleIndex >= 0 && articleIndex < articles.length) {
              final article = articles[articleIndex];
              return _buildDetailView(context, article);
            }
            return _buildErrorView(context, 'Article not found');
          },
          orElse: () => _buildErrorView(context, 'Unable to load article'),
        );
      },
    );
  }

  Widget _buildDetailView(BuildContext context, Article article) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context, article),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle(context, article),
                  const SizedBox(height: 16),
                  _buildPublishedDate(context, article.publishedAt),
                  const SizedBox(height: 24),
                  _buildDescription(context, article),
                  const SizedBox(height: 32),
                  _buildReadMoreButton(context, article),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, Article article) {
    return SliverAppBar(
      expandedHeight: 300.0,
      floating: false,
      pinned: true,
      backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(alpha: 0.8),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_back,
            color: Theme.of(context).iconTheme.color,
          ),
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'article_image_$articleIndex',
          child: _buildArticleImage(context, article.urlToImage),
        ),
      ),
    );
  }

  Widget _buildArticleImage(BuildContext context, String? imageUrl) {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Icon(
              Icons.image_not_supported,
              size: 80,
              color: Theme.of(context).iconTheme.color?.withValues(alpha: 0.5),
            ),
          );
        },
      );
    }
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.article,
        size: 80,
        color: Theme.of(context).iconTheme.color?.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildTitle(BuildContext context, Article article) {
    return Text(
      article.title,
      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            height: 1.3,
          ),
    );
  }

  Widget _buildPublishedDate(BuildContext context, String? publishedAt) {
    if (publishedAt == null || publishedAt.isEmpty) {
      return const SizedBox.shrink();
    }

    try {
      final date = DateTime.parse(publishedAt);
      final formattedDate = DateFormat('MMMM d, yyyy • h:mm a').format(date);

      return Row(
        children: [
          Icon(
            Icons.access_time,
            size: 16,
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
          const SizedBox(width: 6),
          Text(
            formattedDate,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      );
    } catch (e) {
      return Text(
        publishedAt,
        style: Theme.of(context).textTheme.bodyMedium,
      );
    }
  }

  Widget _buildDescription(BuildContext context, Article article) {
    if (article.description.isEmpty) {
      return Text(
        'No description available for this article.',
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Theme.of(context).textTheme.bodyLarge?.color?.withValues(alpha: 0.7),
              height: 1.6,
            ),
      );
    }

    return Text(
      article.description,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            height: 1.6,
          ),
    );
  }

  Widget _buildReadMoreButton(BuildContext context, Article article) {
    if (article.url.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          final Uri url = Uri.parse(article.url);
          try {
            if (await canLaunchUrl(url)) {
              await launchUrl(
                url,
                mode: LaunchMode.externalApplication,
              );
            } else {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Could not open article: ${article.url}'),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
              }
            }
          } catch (e) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Error opening article: $e'),
                  backgroundColor: Theme.of(context).colorScheme.error,
                ),
              );
            }
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Read Full Article',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildErrorView(BuildContext context, String message) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
