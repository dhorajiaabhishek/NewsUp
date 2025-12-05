import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:new_up/domain/entity/article.dart';

part 'articles_state.freezed.dart';

@freezed
class ArticlesState with _$ArticlesState {
  const factory ArticlesState.initial() = ArticlesInitial;
  const factory ArticlesState.loading() = ArticlesLoading;
  const factory ArticlesState.loaded(List<Article> articles) = ArticlesLoaded;
  const factory ArticlesState.error(String message) = ArticlesError;
}
