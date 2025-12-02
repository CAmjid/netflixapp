import 'package:netflixapp/constant/apconstrant.dart';
import 'package:netflixapp/controllers/apiclient.dart';
import 'package:netflixapp/models/movie_model.dart';

class ApiService {

  static Future<List<Movie>> fetchMovies(String type) async {
    String url = '';
    if (type == 'trending') url = ApiConstants.trendingUrl;
    if (type == 'toprated') url = ApiConstants.topRatedUrl;
    if (type == 'upcoming') url = ApiConstants.upcomingUrl;

    final data = await ApiClient.getJson(url);
    if (data != null && data['results'] != null) {
      List results = data['results'];
      return results.map((e) => Movie.fromJson(e)).toList();
    }
    return [];
  }

  
  static Future<List<Movie>> fetchTv(String type) async {
    String url = '';
    if (type == 'popular') {
      url = "${ApiConstants.base}tv/popular?api_key=${ApiConstants.apiKey}";
    }
    if (type == 'toprated') {
      url = "${ApiConstants.base}tv/top_rated?api_key=${ApiConstants.apiKey}";
    }

    final data = await ApiClient.getJson(url);
    if (data != null && data['results'] != null) {
      List results = data['results'];
      return results.map((e) => Movie.fromJson(e)).toList();
    }
    return [];
  }

  
  static Future<Map<String, dynamic>?> fetchDetails(int id, String type) async {
    final url = "${ApiConstants.base}$type/$id?api_key=${ApiConstants.apiKey}";
    return await ApiClient.getJson(url);
  }

  
  static Future<List<Map<String, dynamic>>> fetchCredits(
      int id, String type) async {
    final url =
        "${ApiConstants.base}$type/$id/credits?api_key=${ApiConstants.apiKey}";
    final data = await ApiClient.getJson(url);
    if (data != null && data['cast'] != null) {
      List castList = data['cast'];
      return List<Map<String, dynamic>>.from(castList);
    }
    return [];
  }

  
  static Future<List<Movie>> fetchSimilar(int id, String type) async {
    final url =
        "${ApiConstants.base}$type/$id/similar?api_key=${ApiConstants.apiKey}";
    final data = await ApiClient.getJson(url);
    if (data != null && data['results'] != null) {
      List results = data['results'];
      return results.map((e) => Movie.fromJson(e)).toList();
    }
    return [];
  }

  
  static Future<String?> fetchTrailer(int id, String type) async {
    final url =
        "${ApiConstants.base}$type/$id/videos?api_key=${ApiConstants.apiKey}";
    final data = await ApiClient.getJson(url);

    if (data != null && data['results'] != null) {
      final List results = data['results'];
      if (results.isNotEmpty) {
        final trailer = results.firstWhere(
          (video) =>
              video['type'] == 'Trailer' && video['site'] == 'YouTube',
          orElse: () => null,
        );
        if (trailer != null) {
          return trailer['key'];
        }
      }
    }
    return null;
  }

  
  static Future<List<Movie>> searchMovies(String query) async {
    final url = ApiConstants.searchMovieUrl(query);
    final data = await ApiClient.getJson(url);
    if (data != null && data['results'] != null) {
      List results = data['results'];
      return results.map((e) => Movie.fromJson(e)).toList();
    }
    return [];
  }
}
