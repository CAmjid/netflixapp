class ApiConstants {
  static const String apiKey = "62993259b09bd60f498f3221ef24fe9c";
  static const String base = "https://api.themoviedb.org/3/";
  static const String posterUrl = "https://image.tmdb.org/t/p/w500";

  static const String trendingUrl =
      "${base}discover/movie?api_key=$apiKey&primary_release_year=2023&sort_by=popularity.desc";

  static const String topRatedUrl =
      "${base}discover/movie?include_adult=false&include_video=false&page=1&sort_by=popularity.desc&with_origin_country=IN&api_key=$apiKey";

  static const String upcomingUrl =
      "${base}discover/movie?primary_release_year=2024&sort_by=popularity.desc&api_key=$apiKey";

 
  static String searchMovieUrl(String query) =>
      "${base}search/movie?api_key=$apiKey&query=$query";
}
