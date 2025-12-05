import 'package:new_up/domain/entity/article.dart';
import 'package:new_up/domain/repository/article_repository.dart';

class GetArticlesUseCase {
  final ArticleRepository _articleRepository;

  GetArticlesUseCase(this._articleRepository);

  Future<List<Article>> call() async {
    return await _articleRepository.getArticles();
  }
}
