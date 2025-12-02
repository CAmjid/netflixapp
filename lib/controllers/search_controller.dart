import 'package:get/get.dart';
import 'package:netflixapp/models/movie_model.dart';
import 'package:netflixapp/service/api_service.dart';

class FilterController extends GetxController {
  RxBool isLoading = false.obs;
  final RxList<Movie> results = <Movie>[].obs;

  Future<void> filterSearch(String query) async {
    if (query.isEmpty) return;
    isLoading.value = true;

    final data = await ApiService.searchMovies(query);
    results.value = data;

    isLoading.value = false;
  }
}
