import 'package:new_up/data/data_source/article_data_source.dart';
import 'package:new_up/domain/entity/article.dart';
import 'package:new_up/domain/repository/article_repository.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final ArticleDataSource articleDataSource;

  ArticleRepositoryImpl(this.articleDataSource);

  @override
  Future<List<Article>> getArticles() async {
    final articleModels = await articleDataSource.getArticles();
    return articleModels; // ArticleModel extends Article, so this works
  }
}
