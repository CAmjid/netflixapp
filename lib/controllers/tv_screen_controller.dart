import 'package:get/get.dart';
import 'package:netflixapp/models/movie_model.dart';

import 'package:netflixapp/service/api_service.dart';


class TvController extends GetxController {
  var popularTv = <Movie>[].obs;
  var topRatedTv = <Movie>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchTvShows();
    super.onInit();
  }

  void fetchTvShows() async {
    try {
      isLoading(true);
      popularTv.value = await ApiService.fetchTv('popular');
      topRatedTv.value = await ApiService.fetchTv('toprated');
    } catch (e) {
      print("Error fetching TV shows: $e");
      popularTv.value = [];
      topRatedTv.value = [];
    } finally {
      isLoading(false);
    }
  }
}
