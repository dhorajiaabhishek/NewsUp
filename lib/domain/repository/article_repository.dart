import 'package:new_up/domain/entity/article.dart';

abstract class ArticleRepository {
  Future<List<Article>> getArticles();
}
