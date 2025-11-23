import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  final String _apiKey = "a60f14421e0003e02618b9c168f011ad";
  final String _baseUrl = "https://api.themoviedb.org/3";
  final String _baseImageUrl = "https://image.tmdb.org/t/p/w500";

  Future<List<Movie>> getNowPlayingMovies({int page = 1}) async {
    final response = await http.get(
        Uri.parse('$_baseUrl/movie/now_playing?api_key=$_apiKey&page=$page'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];

      return results.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar film');
    }
  }

  String getPosterUrl(String path) {
    return _baseImageUrl + path;
  }
}
