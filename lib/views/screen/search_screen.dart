import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:netflixapp/constant/apconstrant.dart';
import 'package:netflixapp/controllers/search_controller.dart';

import 'package:netflixapp/views/screen/details_screen.dart';


class SearchScreen extends StatelessWidget {

   const SearchScreen({super.key,});

  
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FilterController());
  final TextEditingController textController = TextEditingController();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'Search for movies...',
            hintStyle: TextStyle(color: Colors.grey),
            border: InputBorder.none,
          ),
          style: const TextStyle(color: Colors.white),
          textInputAction: TextInputAction.search,
          onSubmitted: controller.filterSearch,
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.red),
          );
        } else if (controller.results.isEmpty) {
          return const Center(
            child: Text(
              'No results found.\nTry another name.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          );
        } else {
          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 0.6,
            ),
            itemCount: controller.results.length,
            itemBuilder: (context, index) {
              final movie = controller.results[index];
              return GestureDetector(
                onTap: () {
                  Get.to(()=>DetailsScreen(id: movie.id, type: 'movie'));
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    "${ApiConstants.posterUrl}${movie.posterPath}",
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.error, color: Colors.red),
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
