import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart' show GoRouterHelper;
import 'package:netflixdev/cubit/HomeState.dart';
import 'package:netflixdev/cubit/home_cubit.dart';
import 'package:netflixdev/data/model/movies.dart';
import 'package:netflixdev/navigation/router.dart';
import 'package:netflixdev/utils.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    var homeCubit = HomeCubit();
    return Expanded(
      child: BlocProvider<HomeCubit>(
        create: (context) => homeCubit,
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(8),
              height: 50,
              alignment: Alignment.centerLeft,
              child: SearchBar(
                hintText: "Search",
                leading: Icon(Icons.search),
                onChanged: (value){
                  homeCubit.searchMovies(value);
                },
              ),
            ),
            Expanded(child: MoviesWidget()),
          ],
        ),
      ),
    );
  }
}

class MoviesWidget extends StatelessWidget {
  const MoviesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state.isError) {
          return Center(child: Text(state.errorMessage));
        }
        if (state.isLoading) {
          return Center(child: CircularProgressIndicator());
        }
        if (state.upcomingMovies == null &&
            state.popularMovies == null &&
            state.topRatedMovies == null) {
          return Center(child: Text("No movies found1"));
        }
        if(state.filtered != null){
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Filtered",
                style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
              ),
              MoviesUI(movies: Movies(results: state.filtered)),
            ],
          );
        }
        return Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Upcoming",
                  style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
                ),
                MoviesUI(movies: state.upcomingMovies),
                SizedBox(height: 40,),
                Text(
                  "Trending",
                  style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
                ),
                MoviesUI(movies: state.popularMovies),
                SizedBox(height: 40,),
                Text(
                  "Top Rated",
                  style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
                ),
                MoviesUI(movies: state.topRatedMovies),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MoviesUI extends StatelessWidget {
  final Movies? movies;

  const MoviesUI({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies == null || movies!.results == null || movies!.results!.isEmpty) {
      return Center(child: Text("No movies found"));
    }
    return CarouselSlider(
      options: CarouselOptions(height: 220.0,viewportFraction: 0.17,initialPage: 0,padEnds :false, enableInfiniteScroll: false,reverse: false),
      items: movies!.results!.map((item) {
        return InkWell(
          onTap: () {
            context.go("/$detailsPath",extra: item);
          },
          child: Builder(
            builder: (BuildContext context) {
              return Container(
                  width: 150,
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                      color: Colors.black45
                  ),
                  child: Image.network(
                    "$imageUrl/${item.posterPath!}",
                    fit: BoxFit.cover,
                  )
              );
            },
          ),
        );
      }).toList(),
    );
  }
}
