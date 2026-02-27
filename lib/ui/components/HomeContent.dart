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
    return Expanded(
      child: BlocProvider<HomeCubit>(
        create: (context) => HomeCubit(),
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
                  HomeCubit homeCubit = context.read<HomeCubit>();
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
    double width = MediaQuery.of(context).size.width;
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

        return Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: SingleChildScrollView(
            child: (state.filtered != null && state.filtered!.isNotEmpty) ?
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Filtered",
                  style: TextStyle(color: Colors.white,fontSize: 21,decoration: TextDecoration.none),
                ),
                MoviesCarousel(movies: Movies(results: state.filtered),width: width,),
              ],
            ) :
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Upcoming",
                  style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
                ),
                MoviesCarousel(movies: state.upcomingMovies,width: width,),
                SizedBox(height: 40,),
                Text(
                  "Trending",
                  style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
                ),
                MoviesCarousel(movies: state.popularMovies,width: width,),
                SizedBox(height: 40,),
                Text(
                  "Top Rated",
                  style: TextStyle(color: Colors.white,fontSize: 22,decoration: TextDecoration.none),
                ),
                MoviesCarousel(movies: state.topRatedMovies,width: width,),
              ],
            ),
          ),
        );
      },
    );
  }
}



class MoviesCarousel extends StatelessWidget {
  final Movies? movies;
  final double width;

  const MoviesCarousel({super.key, required this.movies,required this.width});

  @override
  Widget build(BuildContext context) {
    if (movies == null || movies!.results == null || movies!.results!.isEmpty) {
      return Center(child: Text("No movies found"));
    }

    return CarouselSlider(
      options: CarouselOptions(height: 220.0,viewportFraction:(width < 600) ? 0.3 : ((width < 1000) ? 0.17 : 0.1),initialPage: 0,padEnds :false, enableInfiniteScroll: false,reverse: false),
      items: movies!.results!.map((item) {
        return InkWell(
          onTap: () {
            context.go("/$detailsPath",extra: item);
          },
          child: Builder(
            builder: (BuildContext context) {
              return Container(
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
