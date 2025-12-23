import 'package:flutter/material.dart';
import 'package:mock_practice_1/data/data_source/movie_list_data_source.dart';
import 'package:mock_practice_1/data/models/movie_data.dart';

class MovieProvider extends ChangeNotifier {
  // inject Data Source;
  MovieListDataSource movieListDataSource;
  MovieProvider({required this.movieListDataSource}) {
    fetchAllMovieData();
  }

  // private variables
  bool _isLoading = true;
  List<MovieData> _movieList = [];

  // getters
  getIsLoading() => _isLoading;
  getMovieList() => _movieList;

  // functions
  fetchAllMovieData() async {
    _isLoading = true;
    _movieList = await movieListDataSource.getAllMovies();
    _isLoading = false;
    notifyListeners();
  }
}
