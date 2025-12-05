import 'package:go_router/go_router.dart';
import 'package:new_up/presentation/article/pages/article_detail.dart';
import 'package:new_up/presentation/article/pages/articles.dart';

class RouteGenerator {
  static GoRouter route = GoRouter(
    initialLocation: ArticlesPage.route,
    routes: [
      GoRoute(
        path: ArticlesPage.route,
        builder: (context, state) => ArticlesPage(),
        routes: [
          GoRoute(
            path: 'details/:id',
            builder: (context, state) {
              final id = state.pathParameters['id'];
              final index = int.tryParse(id ?? '') ?? 0;
              return ArticleDetailPage(articleIndex: index);
            },
          ),
        ],
      ),
    ],
  );
}
