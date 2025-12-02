import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:netflixapp/controllers/changing_controller.dart';
import 'package:netflixapp/views/screen/home_screen.dart';
import 'package:netflixapp/views/screen/movie_screen.dart';
import 'package:netflixapp/views/screen/search_screen.dart';
import 'package:netflixapp/views/screen/tv_screen.dart';

class BottomBarScreen extends StatelessWidget {

  const BottomBarScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(Changingcontroller());

    final List<Widget> screens = [
      const HomeScreen(),
      const TvScreen(),
      const Moviescreen(),
      SearchScreen()
    ];

    return Obx(() => Scaffold(
          body: screens[controller.selectedindex.value],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.selectedindex.value,
            backgroundColor: Colors.black,
            selectedItemColor: Colors.redAccent,
            unselectedItemColor: Colors.grey,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              controller.checkData(index);
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.tv),
                label: 'TV Shows',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.movie_creation_outlined),
                label: 'Movies',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Search',
              ),
            ],
          ),
        ));
  }
}
