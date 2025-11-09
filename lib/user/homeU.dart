import 'package:flutter/material.dart';
import '../widgets/dieuhuong.dart';
import 'video.dart';           // HeroSection
import 'danhsachphim.dart';   // MovieRow
import 'footer.dart';         // FooterSection
import '../data/movie.dart';         // Danh sách phim


class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: const NavBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroSection(),
            Container(
              width: double.infinity,
              color: Colors.grey.shade900,
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MovieRow(title: "Xem gì tiếp theo", movies: moviesNext),
                  SizedBox(height: 60),
                  MovieRow(title: "Phim đề xuất cho bạn", movies: moviesSuggest),
                  SizedBox(height: 60),
                  MovieRow(title: "Xu hướng hôm nay", movies: moviesTrending),
                  SizedBox(height: 60),
                  MovieRow(title: "Phim Hàn Quốc được yêu thích", movies: moviesKorea),
                  SizedBox(height: 60),
                  FooterSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
