import 'package:flutter/material.dart';
import '../data/movie.dart';
import '../models/cautrucphim.dart'; // màn hình chi tiết phim (bạn đã có)

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key});

  @override
  State<MovieListPage> createState() => _MovieListPageState();
}

class _MovieListPageState extends State<MovieListPage> {
  String selectedGenre = 'Tất cả';
  List<String> genres = [];

  @override
  void initState() {
    super.initState();
    genres = ['Tất cả'];
    for (var movie in movies) {
      for (var g in movie.genre.split(', ')) {
        if (!genres.contains(g)) genres.add(g);
      }
    }
  }

  List<Movie> get filteredMovies {
    if (selectedGenre == 'Tất cả') return movies;
    return movies.where((m) => m.genre.contains(selectedGenre)).toList();
  }

  void saveMovie(Movie movie) {
    if (!savedMovies.contains(movie)) {
      setState(() {
        savedMovies.add(movie);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${movie.title} đã được lưu!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách phim'),
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          // Dropdown lọc thể loại
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButton<String>(
              value: selectedGenre,
              items: genres
                  .map((g) => DropdownMenuItem(
                        value: g,
                        child: Text(g),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedGenre = value!;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = filteredMovies[index];
                return ListTile(
                  leading: SizedBox(
                    width: 50,
                    height: 80,
                    child: movie.buildPoster(fit: BoxFit.cover),
                  ),
                  title: Text(movie.title),
                  subtitle: Text(movie.genre),
                  trailing: IconButton(
                    icon: const Icon(Icons.bookmark_add_outlined),
                    onPressed: () => saveMovie(movie),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MovieDetailPage(movie: movie),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
