import 'package:bloc/bloc.dart';
import 'package:new_up/core/exceptions/exceptions.dart';
import 'package:new_up/domain/repository/article_repository.dart';
import 'package:new_up/domain/usecase/get_articles_usecase.dart';
import 'package:new_up/presentation/article/bloc/articles_event.dart';
import 'package:new_up/presentation/article/bloc/articles_state.dart';

class ArticlesBloc extends Bloc<ArticlesEvent, ArticlesState> {
  final ArticleRepository _articleRepository;
  late GetArticlesUseCase getArticlesUseCase;

  ArticlesBloc({required ArticleRepository articleRepository})
    : _articleRepository = articleRepository,
      super(const ArticlesState.initial()) {
    getArticlesUseCase = GetArticlesUseCase(_articleRepository);
    on<LoadArticles>(_onLoadArticles);
  }

  Future<void> _onLoadArticles(
    LoadArticles event,
    Emitter<ArticlesState> emit,
  ) async {
    emit(const ArticlesState.loading());

    try {
      final articles = await getArticlesUseCase.call();
      emit(ArticlesState.loaded(articles));
    } on NetworkException catch (e) {
      emit(ArticlesState.error(e.message));
    } on ApiException catch (e) {
      emit(ArticlesState.error(e.message));
    } on ParseException catch (e) {
      emit(ArticlesState.error(e.message));
    } catch (e) {
      emit(ArticlesState.error('An unexpected error occurred: $e'));
    }
  }
}
