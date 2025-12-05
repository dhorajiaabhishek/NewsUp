import 'package:get_it/get_it.dart';
import 'package:new_up/data/data_source/article_data_source.dart';
import 'package:new_up/data/repository/article_repository_impl.dart';
import 'package:new_up/domain/repository/article_repository.dart';

class Injector {
  static Future<void> init() async {
    final dataSource = ArticleDataSourceImpl();
    final repo = ArticleRepositoryImpl(dataSource);
    GetIt.I.registerLazySingleton<ArticleRepository>(() => repo);
    GetIt.I.registerLazySingleton<ArticleDataSource>(() => dataSource);
  }
}
