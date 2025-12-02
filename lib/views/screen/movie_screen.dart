import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:netflixapp/controllers/api_controller.dart';
import 'package:netflixapp/views/widgets/movie_card.dart';


class Moviescreen extends StatelessWidget {
  const Moviescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MovieController());

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Movies"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.redAccent),
          );
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildSection("Trending Movies", controller.trendingMovies),
              buildSection("Top Rated Movies", controller.topRatedMovies),
              buildSection("Upcoming Movies", controller.upcomingMovies),
            ],
          ),
        );
      }),
    );
  }

  Widget buildSection(String title, List movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCard(
                posterPath: movie.posterPath,
                id: movie.id,
                type: "movie", 
              );
            },
          ),
        ),
      ],
    );
  }
}
