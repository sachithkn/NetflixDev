import 'package:netflixdev/data/model/movies.dart';

class HomeState {
  Movies? topRatedMovies;
  Movies? upcomingMovies;
  Movies? popularMovies;
  List<Results>? filtered;
  bool isLoading;
  bool isError;
  String errorMessage;

  HomeState({
    required this.topRatedMovies,
    required this.upcomingMovies,
    required this.popularMovies,
    required this.filtered,
    required this.isLoading,
    required this.isError,
    required this.errorMessage,
  });

  HomeState copyWith({
    Movies? topRatedMovies,
    Movies? upcomingMovies,
    Movies? popularMovies,
    List<Results>? filtered,
    bool? isLoading,
    bool? isError,
    String? errorMessage,
  }) {
    return HomeState(
      topRatedMovies: topRatedMovies ?? this.topRatedMovies,
      upcomingMovies: upcomingMovies ?? this.upcomingMovies,
      popularMovies: popularMovies ?? this.popularMovies,
      filtered: filtered ?? this.filtered,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
