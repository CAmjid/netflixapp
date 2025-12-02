import 'package:flutter/material.dart';

import 'package:netflixapp/constant/apconstrant.dart';
import 'package:netflixapp/views/screen/details_screen.dart';
import 'package:get/get.dart';

class MovieCard extends StatelessWidget {
  final String posterPath;
  final int id;
  final String type;

  const MovieCard({
    super.key,
    required this.posterPath,
    required this.id,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => DetailsScreen(id: id, type: 'movie'));
      },

      child: Container(
        width: 120,
        height: 180,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: NetworkImage("${ApiConstants.posterUrl}$posterPath"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
