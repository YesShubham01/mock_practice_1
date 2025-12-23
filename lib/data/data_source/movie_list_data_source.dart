import 'package:mock_practice_1/data/models/movie_data.dart';

abstract class MovieListDataSource {
  Future<List<MovieData>> getAllMovies();
}

class MockMovieListDataSource extends MovieListDataSource {
  @override
  Future<List<MovieData>> getAllMovies() async {
    await Future.delayed(Duration(seconds: 3));
    List<MovieData> list = [
      MovieData(
        title: "Movie1",
        description: "description for movie 1",
        image: "placeholder_link",
      ),
      MovieData(
        title: "Movie2",
        description: "description for movie 2",
        image: "placeholder_link",
      ),
      MovieData(
        title: "Movie3",
        description: "description for movie 3",
        image: "placeholder_link",
      ),
      MovieData(
        title: "Movie4",
        description: "description for movie 4",
        image: "placeholder_link",
      ),
    ];

    return list;
  }
}
