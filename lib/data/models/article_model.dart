import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:new_up/domain/entity/article.dart';

part 'article_model.freezed.dart';
part 'article_model.g.dart';

@freezed
abstract class ArticleModel extends Article with _$ArticleModel {
  const ArticleModel._() : super();

  const factory ArticleModel({
    // ignore: invalid_annotation_target
    @Default('') @JsonKey(defaultValue: '') String title,
    @Default('') @JsonKey(defaultValue: '') String urlToImage,
    @Default('') @JsonKey(defaultValue: '') String publishedAt,
    @Default('') @JsonKey(defaultValue: '') String description,
    @Default('') @JsonKey(defaultValue: '') String url,
  }) = _ArticleModel;

  factory ArticleModel.fromJson(Map<String, dynamic> json) =>
      _$ArticleModelFromJson(json);

  factory ArticleModel.fromEntity(Article article) => ArticleModel(
    title: article.title,
    urlToImage: article.urlToImage,
    publishedAt: article.publishedAt,
    description: article.description,
    url: article.url,
  );
}
