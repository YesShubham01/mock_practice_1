import 'package:flutter/material.dart';
import 'package:mock_practice_1/data/models/movie_data.dart';
import 'package:mock_practice_1/provider/movie_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MovieProvider>(
        builder: (context, state, child) {
          List<MovieData> list = state.getMovieList();
          bool isLoading = state.getIsLoading();

          if (isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          return Center(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Card(
                    child: ListTile(
                      leading: Text(list[index].image),
                      title: Text(list[index].title),
                      subtitle: Text(list[index].description),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
