import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:new_up/core/injections/injector.dart';
import 'package:new_up/core/router/route_generator.dart';
import 'package:new_up/presentation/article/bloc/articles_bloc.dart';

void main() async {
  await Injector.init();
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late ArticlesBloc bloc;

  @override
  void initState() {
    bloc = ArticlesBloc(articleRepository: GetIt.I.get());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => bloc,
      child: MaterialApp.router(
        routerConfig: RouteGenerator.route,
        title: 'NewUp',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF121212),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1E1E1E),
          ),
          cardTheme: const CardThemeData(
            color: Color(0xFF1E1E1E),
          ),
        ),
        themeMode: ThemeMode.dark,
      ),
    );
  }
}
