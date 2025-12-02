import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:netflixapp/controllers/tv_screen_controller.dart';
import 'package:netflixapp/views/widgets/movie_card.dart';

class TvScreen extends StatelessWidget {
  const TvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TvController());

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("TV Shows"),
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
              buildSection("Popular TV Shows", controller.popularTv),
              buildSection("Top Rated TV Shows", controller.topRatedTv),
            ],
          ),
        );
      }),
    );
  }

  Widget buildSection(String title, List tvShows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: tvShows.length,
            itemBuilder: (context, index) {
              final tv = tvShows[index];
              return MovieCard(
                posterPath: tv.posterPath,
                id: tv.id,
                type: "tv",
              );
            },
          ),
        ),
      ],
    );
  }
}
