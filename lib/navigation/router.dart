import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:netflixdev/data/model/movies.dart';
import 'package:netflixdev/ui/DetailsScreen.dart';
import 'package:netflixdev/ui/HomeScreen.dart';

const String detailsPath = "details";

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const HomeScreen();
      },
      routes: <RouteBase>[
        GoRoute(
          path: detailsPath,
          builder: (BuildContext context, GoRouterState state) {
            Results result = state.extra as Results;
            return DetailsScreen(result: result);
          },
        ),
      ],
    ),
  ],
);
