// lib/models/movie.dart

class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

// Danh sách dữ liệu mẫu (Mock data)
final List<Movie> allMovies = [
  Movie(
    title: "Inception",
    year: 2010,
    genres: ["Action", "Sci-Fi", "Thriller"],
    posterUrl: "https://media-cdn-v2.laodong.vn/storage/newsportal/2020/8/14/827987/6.jpg",
    rating: 8.8,
  ),
  Movie(
    title: "The Dark Knight",
    year: 2008,
    genres: ["Action", "Crime", "Drama"],
    posterUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUrcNG-fg-Hv3bi5ei63qjzHbAOz2SKyxe3g&s",
    rating: 9.0,
  ),
  Movie(
    title: "The Hangover",
    year: 2009,
    genres: ["Comedy"],
    posterUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFUjE12fCJDyC9lDlPibkZfLOLk9cthoc5Sw&s",
    rating: 7.7,
  ),
  Movie(
    title: "Interstellar",
    year: 2014,
    genres: ["Adventure", "Drama", "Sci-Fi"],
    posterUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtbzR2UKOINEzE_8XOTUjB_Rt9TFHeeCoWgg&s",
    rating: 8.6,
  ),
  Movie(
    title: "Die Hard",
    year: 1988,
    genres: ["Action", "Thriller"],
    posterUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRsAxOq1gspwLgHzhC4veIh-w-VOn6mOdkYxQ&s",
    rating: 8.2,
  ),
];