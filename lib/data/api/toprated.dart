import 'dart:collection';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:netflixdev/data/model/movies.dart';
import 'package:netflixdev/utils.dart';

Future<Movies> getTopRatedMovies() async{
  var uri = Uri.parse("$url$topRatedUrl");
  HashMap<String,String> header = HashMap<String, String>();
  header["Authorization"] = "Bearer $apiKey";
  var response = await http.get(uri, headers: header);
  if(response.statusCode == 200 && response.body.isNotEmpty){
    return Movies.fromJson(jsonDecode(response.body));
  }else{
    throw Exception("Failed to load movies");
  }
}