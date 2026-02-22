// lib/screens/genre_screen.dart
import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/genre_chips.dart';
import '../widgets/sort_dropdown.dart';

class GenreScreen extends StatefulWidget {
  const GenreScreen({Key? key}) : super(key: key);

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  // --- Các biến trạng thái (State) ---
  String searchQuery = '';
  Set<String> selectedGenres = {};
  String selectedSort = 'A-Z';

  // Danh sách cấu hình gốc
  final List<String> allGenres = ["Action", "Sci-Fi", "Thriller", "Crime", "Drama", "Comedy", "Adventure"];
  final List<String> sortOptions = ['A-Z', 'Z-A', 'Year', 'Rating'];

  // --- Logic Lọc và Sắp xếp ---
  List<Movie> get visibleMovies {
    // 1. Lọc phim theo tìm kiếm và thể loại
    List<Movie> filtered = allMovies.where((movie) {
      final matchesSearch = movie.title.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesGenre = selectedGenres.isEmpty || 
                           movie.genres.any((genre) => selectedGenres.contains(genre));
      return matchesSearch && matchesGenre;
    }).toList();

    // 2. Sắp xếp danh sách đã lọc
    filtered.sort((a, b) {
      switch (selectedSort) {
        case 'A-Z': return a.title.compareTo(b.title);
        case 'Z-A': return b.title.compareTo(a.title);
        case 'Year': return b.year.compareTo(a.year); // Năm mới nhất xếp trước
        case 'Rating': return b.rating.compareTo(a.rating); // Điểm cao xếp trước
        default: return 0;
      }
    });
    
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Movie'), 
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thanh tìm kiếm
              CustomSearchBar(
                onChanged: (value) => setState(() => searchQuery = value),
              ),
              const SizedBox(height: 16),
              
              // Tiêu đề Thể loại + Badge đếm + Nút Xóa bộ lọc (Bonus)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text("Genres", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(width: 8),
                      // Badge chỉ hiện khi có thể loại được chọn
                      if (selectedGenres.isNotEmpty)
                        Badge(
                          label: Text('${selectedGenres.length}'),
                          child: const Icon(Icons.filter_list, size: 20),
                        ),
                    ],
                  ),
                  // Nút Clear Filters hiện lên khi có thao tác lọc
                  if (selectedGenres.isNotEmpty)
                    TextButton.icon(
                      onPressed: () {
                        setState(() {
                          selectedGenres.clear();
                        });
                      },
                      icon: const Icon(Icons.clear, size: 16),
                      label: const Text("Clear filters"),
                    ),
                ],
              ),
              const SizedBox(height: 8),

              // Cụm thẻ Thể loại (Wrap)
              GenreChips(
                allGenres: allGenres,
                selectedGenres: selectedGenres,
                onSelected: (genre, selected) {
                  setState(() {
                    selected ? selectedGenres.add(genre) : selectedGenres.remove(genre);
                  });
                },
              ),
              const SizedBox(height: 16),

              // Menu Sắp xếp (Dropdown)
              SortDropdown(
                selectedSort: selectedSort,
                sortOptions: sortOptions,
                onChanged: (newValue) {
                  if (newValue != null) setState(() => selectedSort = newValue);
                },
              ),
              const SizedBox(height: 16),

              // Danh sách Phim với LayoutBuilder (Đáp ứng mọi màn hình)
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final movies = visibleMovies;
                    
                    if (movies.isEmpty) {
                      return const Center(child: Text("No movies found matching your filters."));
                    }

                    // Màn hình rộng >= 800px -> Dùng GridView (Tablet, Web)
                    if (constraints.maxWidth >= 800) {
                      return GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                        itemCount: movies.length,
                        itemBuilder: (context, index) => MovieCard(movie: movies[index]),
                      );
                    } 
                    // Màn hình hẹp < 800px -> Dùng ListView (Điện thoại)
                    else {
                      return ListView.builder(
                        itemCount: movies.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: SizedBox(
                              height: 250, // Chiều cao thẻ trên mobile
                              child: MovieCard(movie: movies[index]),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}