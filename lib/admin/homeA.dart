import 'dart:convert';
import 'package:flutter/material.dart';
import '../data/movie.dart';
import 'add.dart';
import 'delete.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends State<AdminHome> {
  final List<Movie> allMovies = movies; // Dữ liệu mẫu tạm thời

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Row(
          children: [
            Icon(Icons.dashboard, color: Colors.redAccent, size: 26),
            SizedBox(width: 8),
            Text(
              'Bảng điều khiển Admin',
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          // Nút thêm phim
          Tooltip(
            message: 'Thêm phim mới',
            child: IconButton(
              icon: const Icon(Icons.movie_creation_outlined, color: Colors.white),
              onPressed: () async {
                final added = await Navigator.push<bool>(
                  context,
                  MaterialPageRoute(builder: (context) => const ThemPhim()),
                );
                if (added == true) setState(() {});
              },
            ),
          ),

          // Nút xóa phim
          Tooltip(
            message: 'Xoá phim',
            child: IconButton(
              icon: const Icon(Icons.delete_forever, color: Colors.redAccent),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DeleteMovie()),
                );
                setState(() {});
              },
            ),
          ),

          // Ảnh admin
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: const AssetImage('assets/logo.jpg'),
              backgroundColor: Colors.grey[800],
            ),
          ),

          // Đăng xuất
          Tooltip(
            message: 'Đăng xuất',
            child: IconButton(
              icon: const Icon(Icons.logout_rounded, color: Colors.grey),
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: allMovies.isEmpty
            ? const Center(
                child: Text(
                  'Chưa có phim nào. Hãy thêm phim mới!',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              )
            : GridView.builder(
                itemCount: allMovies.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5, // 5 phim mỗi hàng
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.7, // tỉ lệ khung
                ),
                itemBuilder: (context, index) {
                  final movie = allMovies[index];
                  final image = movie.posterUrl.length > 100
                      ? MemoryImage(base64Decode(movie.posterUrl))
                      : AssetImage(movie.posterUrl) as ImageProvider;

                  return GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('📽 ${movie.title}')),
                      );
                    },
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: image,
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withOpacity(0.7),
                                Colors.transparent,
                              ],
                            ),
                          ),
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    movie.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    movie.year,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
