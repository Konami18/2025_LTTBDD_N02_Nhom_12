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
  State<ThemPhim> createState() => _ThemPhimState();
}

class _ThemPhimState extends State<ThemPhim> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  int _selectedYear = DateTime.now().year;
  String _selectedGenre = 'Hành động';
  Uint8List? _imageBytes;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      setState(() => _imageBytes = bytes);
    }
  }

  void _saveMovie() {
    if (_titleController.text.trim().isEmpty || _imageBytes == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đủ thông tin phim')),
      );
      return;
    }

    final posterBase64 = base64Encode(_imageBytes!);
    final newMovie = Movie(
      title: _titleController.text.trim(),
      posterUrl: posterBase64,
      description: _descController.text.isEmpty
          ? 'Không có mô tả cho phim này.'
          : _descController.text,
      year: _selectedYear.toString(),
      genre: _selectedGenre,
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
            PosterPicker(imageBytes: _imageBytes, onTap: _pickImage),
            const SizedBox(height: 30),
            InputField(_titleController, 'Tên phim'),
            const SizedBox(height: 20),
            InputField(_descController, 'Mô tả phim', maxLines: 3),
            const SizedBox(height: 20),
            YearDropdown(selectedYear: _selectedYear, onChanged: (v) => setState(() => _selectedYear = v)),
            const SizedBox(height: 25),
            GenreDropdown(selectedGenre: _selectedGenre, onChanged: (v) => setState(() => _selectedGenre = v)),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: _saveMovie,
              child: const Text('LƯU PHIM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
