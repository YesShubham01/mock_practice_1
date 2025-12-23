import 'package:flutter/material.dart';
import 'package:mock_practice_1/data/data_source/movie_list_data_source.dart';
import 'package:mock_practice_1/presentation/home_screen.dart';
import 'package:mock_practice_1/provider/movie_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // creating instance here to inject in [MovieProvider]
    final movieListDataSource = MockMovieListDataSource();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<MovieProvider>(
          create: (_) =>
              MovieProvider(movieListDataSource: movieListDataSource),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: HomeScreen(),
      ),
    );
  }
}
