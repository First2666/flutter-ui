import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../screens/movie_detail_screen.dart';
import '../controllers/watchlist_controller.dart';

class MovieCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String genre;
  final String rating;

  const MovieCard({
    super.key,
    required this.title,
    required this.imageUrl,
    this.genre = 'Action',
    this.rating = '4.8',
  });

  Color _getGenreColor(String genre) {
    switch (genre.toLowerCase()) {
      case 'action':
      case 'แอ็กชัน':
        return Colors.red;
      case 'comedy':
      case 'ตลก':
        return Colors.orange;
      case 'sci-fi':
      case 'ไซไฟ':
        return Colors.teal;
      case 'drama':
      case 'ดราม่า':
        return Colors.purple;
      case 'romance':
      case 'โรแมนติก':
        return Colors.pink;
      case 'thriller':
      case 'ระทึกขวัญ':
        return Colors.deepOrange;
      case 'fantasy':
      case 'แฟนตาซี':
        return Colors.green;
      default:
        return AppTheme.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final genreColor = _getGenreColor(genre);
    final WatchlistController watchlistController = Get.find();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MovieDetailScreen(),
              settings: RouteSettings(
                arguments: {'title': title, 'imageUrl': imageUrl},
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: 155,
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primary.withOpacity(0.12),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                Expanded(
                  flex: 5,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppTheme.divider,
                          child: const Center(
                            child: Icon(
                              Icons.movie_rounded,
                              color: AppTheme.textLight,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                      // Rating Badge
                      Positioned(
                        top: 10,
                        right: 10,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Colors.amber,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    rating,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Content
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textDark,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: genreColor.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(
                            genre,
                            style: TextStyle(
                              color: genreColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
