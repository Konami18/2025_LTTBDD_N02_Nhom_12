  import 'dart:typed_data';
  import 'dart:convert';
  import 'package:flutter/material.dart';
  import 'package:image_picker/image_picker.dart';
  import '../data/movie.dart';
  import 'theloaiadd.dart';
  import 'nhaplieuadd.dart';
  import 'namadd.dart';
  import 'chonanhadd.dart';

  class ThemPhim extends StatefulWidget {
    const ThemPhim({super.key});

    @override
    State<ThemPhim> createState() => ThemPhimState();
  }

  class ThemPhimState extends State<ThemPhim> {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    int selectedYear = DateTime.now().year;
    String selectedGenre = 'Hành động';
    Uint8List? imageBytes;
    final ImagePicker picker = ImagePicker();

    Future<void> pickImage() async {
      final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
      if (picked != null) {
        final bytes = await picked.readAsBytes();
        setState(() => imageBytes = bytes);
      }
    }

    void saveMovie() {
      if (titleController.text.trim().isEmpty || imageBytes == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vui lòng nhập đủ thông tin phim')),
        );
        return;
      }

      final posterBase64 = base64Encode(imageBytes!);
      final newMovie = Movie(
        title: titleController.text.trim(),
        posterUrl: posterBase64,
        description: descController.text.isEmpty
            ? 'Không có mô tả cho phim này.'
            : descController.text,
        year: selectedYear.toString(),
        genre: selectedGenre,
        duration: '120 phút',
      );

      movies.insert(0, newMovie);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Đã thêm phim "${newMovie.title}"')),
      );

      Navigator.pop(context, true);
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text('Thêm phim mới', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.black,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PosterPicker(imageBytes: imageBytes, onTap: pickImage),
              const SizedBox(height: 30),
              InputField(titleController, 'Tên phim'),
              const SizedBox(height: 20),
              InputField(descController, 'Mô tả phim', maxLines: 3),
              const SizedBox(height: 20),
              YearDropdown(selectedYear: selectedYear, onChanged: (v) => setState(() => selectedYear = v)),
              const SizedBox(height: 25),
              GenreDropdown(selectedGenre: selectedGenre, onChanged: (v) => setState(() => selectedGenre = v)),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: saveMovie,
                child: const Text('LƯU PHIM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      );
    }
  }
