import 'package:get/get.dart';

import 'package:netflixapp/models/movie_model.dart';
import 'package:netflixapp/service/api_service.dart';


class MovieController extends GetxController {
  var trendingMovies = <Movie>[].obs;
  var topRatedMovies = <Movie>[].obs;
  var upcomingMovies = <Movie>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchAllMovies();
    super.onInit();
  }

  void fetchAllMovies() async {
    isLoading(true);
    trendingMovies.value = await ApiService.fetchMovies('trending');
    topRatedMovies.value = await ApiService.fetchMovies('toprated');
    upcomingMovies.value = await ApiService.fetchMovies('upcoming');
    isLoading(false);
  }
}