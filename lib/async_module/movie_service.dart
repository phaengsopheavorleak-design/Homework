import 'package:flutter_application/api_key.dart';
import 'package:flutter_application/async_module/movie_detail_model.dart';
import 'package:flutter_application/async_module/the_movie_model.dart';
import 'package:http/http.dart' as http;


class MovieService {
  final _baseUrl = "https://api.themoviedb.org/3/movie";

  Future<TheMovieModel> read() async {
    try {
      final url = "$_baseUrl/now_playing?api_key=$apiKey";
      http.Response response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return theMovieModelFromJson(response.body);
      } else {
        throw Exception("Error status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e.toString()");
    }
    
  }
  Future<MovieDetailModel> get(String movieId) async {
    try {
      final url ="$_baseUrl/$movieId?api_key=$apiKey";
      http.Response response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return movieDetailModelFromJson(response.body);
      } else {
        throw Exception("Error status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error: $e.toString()");
    }
    
  }
    
}