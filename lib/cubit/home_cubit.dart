import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflixdev/cubit/HomeState.dart';
import 'package:netflixdev/data/api/toprated.dart';
import 'package:netflixdev/data/api/trending.dart';
import 'package:netflixdev/data/api/upcoming.dart';
import 'package:netflixdev/data/model/movies.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit()
    : super(
        HomeState(
          topRatedMovies: null,
          upcomingMovies: null,
          popularMovies: null,
          filtered: null,
          isLoading: false,
          isError: false,
          errorMessage: "",
        ),
      ) {
    getTopRatedMoviesList();
    getTrendingMoviesList();
    getUpcomingMoviesList();
  }

  void getTopRatedMoviesList() async {
    emit(state.copyWith(isLoading: true));
    try {
      getTopRatedMovies().then(
        (value) => {
          emit(state.copyWith(topRatedMovies: value, isLoading: false)),
        },
      );
    } on Exception catch (_) {
      emit(
        state.copyWith(
          isError: true,
          errorMessage: "Network error! Try again..",
          isLoading: false,
        ),
      );
    }
  }

  void getTrendingMoviesList() async {
    emit(state.copyWith(isLoading: true));
    try {
      getTrendingMovies().then(
        (value) => {
          emit(state.copyWith(popularMovies: value, isLoading: false)),
        },
      );
    } on Exception catch (_) {
      emit(
        state.copyWith(
          isError: true,
          errorMessage: "Network error! Try again..",
          isLoading: false,
        ),
      );
    }
  }

  void getUpcomingMoviesList() async {
    emit(state.copyWith(isLoading: true));
    try {
      getUpcomingMovies().then(
        (value) => {
          emit(state.copyWith(upcomingMovies: value, isLoading: false)),
        },
      );
    } on Exception catch (_) {
      emit(
        state.copyWith(
          isError: true,
          errorMessage: "Network error! Try again..",
          isLoading: false,
        ),
      );
    }
  }

  Future<void> searchMovies(String value) async {
    if (value.isEmpty) {
      emit(state.copyWith(filtered: List.empty()));
      return;
    }

    await Future((){
      List<Results> filtered = getList(value);
      emit(state.copyWith(filtered: filtered, isLoading: false));
    });

 }

  List<Results> getList(String value) {

    final filtered1 = state.topRatedMovies!.results!
        .where(
          (movie) => movie.title!.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    final filtered2 = state.popularMovies!.results!
        .where(
          (movie) => movie.title!.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    final filtered3 = state.upcomingMovies!.results!
        .where(
          (movie) => movie.title!.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();

    return [...filtered1,...filtered2,...filtered3];
  }
}
