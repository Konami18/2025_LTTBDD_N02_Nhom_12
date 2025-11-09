import 'dart:convert';
import 'package:flutter/material.dart';
import '../data/movie.dart';

class DeleteMovie extends StatefulWidget {
  const DeleteMovie({super.key});

  @override
  State<DeleteMovie> createState() => _DeleteMovieState();
}

class _DeleteMovieState extends State<DeleteMovie> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          ' Xoá phim',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
      ),

      body: movies.isEmpty
          ? const Center(
              child: Text(
                'Không có phim nào để xoá ',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            )
          : ListView.separated(
              itemCount: movies.length,
              separatorBuilder: (_, __) =>
                  const Divider(color: Colors.white24),
              itemBuilder: (context, index) {
                final movie = movies[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: movie.posterUrl.length > 100
                        ? Image.memory(
                            base64Decode(movie.posterUrl),
                            width: 60,
                            height: 80,
                            fit: BoxFit.cover,
                          )
                        : Image.asset(
                            movie.posterUrl,
                            width: 60,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                  ),
                  title: Text(
                    movie.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  trailing: IconButton(
                    icon:
                        const Icon(Icons.delete_forever, color: Colors.red),
                    onPressed: () => _confirmDelete(context, movie),
                  ),
                );
              },
            ),
    );
  }





  void _confirmDelete(BuildContext context, Movie movie) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Xác nhận xoá phim',
            style:
                TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Bạn có chắc muốn xoá "${movie.title}" không?',
            style: const TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Huỷ',
                  style: TextStyle(color: Colors.white60)),
            ),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  movies.remove(movie); // ✅ Xoá đúng danh sách tổng
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Đã xoá "${movie.title}"'),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.check, size: 18),
              label: const Text('Xoá'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
            ),
          ],
        );
      },
    );
  }
}
