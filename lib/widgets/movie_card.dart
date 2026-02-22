// lib/widgets/movie_card.dart
import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // LOGIC STEP 8: Điều chỉnh giao diện dựa trên chiều rộng thẻ
          final isWideCard = constraints.maxWidth > 300;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Chỉ dùng Expanded cho tấm ảnh!
              // Ảnh sẽ linh hoạt chiếm toàn bộ không gian còn lại của thẻ (khoảng 200px)
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      movie.posterUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              
              // 2. BỎ Expanded ở phần chữ.
              // Padding và Column này sẽ tự động cao khoảng 45-50px để chứa vừa đủ nội dung.
              Padding(
                padding: EdgeInsets.all(isWideCard ? 12.0 : 8.0), // Màn rộng thì đệm dày hơn
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: isWideCard ? 16 : 14, // Chữ to/nhỏ tùy độ rộng của thẻ
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis, // Nếu tên phim quá dài sẽ hiện "..."
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("${movie.year}", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text("${movie.rating}", style: const TextStyle(fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}