import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_theme.dart';
import '../screens/movie_detail_screen.dart';
import '../screens/actor_detail_screen.dart';

class MovieCard extends StatefulWidget {
  final String title;
  final String imageUrl;
  final String genre;
  final String rating;

  const MovieCard({
    super.key,
    required this.title,
    required this.imageUrl,
    this.genre = 'แอคชั่น',
    this.rating = '8.0',
  });

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  double _scale = 1.0;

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
    final genreColor = _getGenreColor(widget.genre);
    
    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeInOut,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTapDown: (_) => setState(() => _scale = 0.95),
          onTapUp: (_) => setState(() => _scale = 1.0),
          onTapCancel: () => setState(() => _scale = 1.0),
          onTap: () {
            if (widget.genre == 'นักแสดง') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ActorDetailScreen(),
                  settings: RouteSettings(
                    arguments: {'name': widget.title, 'imageUrl': widget.imageUrl},
                  ),
                ),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MovieDetailScreen(),
                  settings: RouteSettings(
                    arguments: {'title': widget.title, 'imageUrl': widget.imageUrl, 'genre': widget.genre, 'rating': widget.rating},
                  ),
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(24),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppTheme.textDark.withValues(alpha: 0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // 1. Full cover image
                Hero(
                  tag: widget.title,
                  child: Image.network(
                    widget.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                          color: Colors.white,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: AppTheme.surface,
                      child: const Icon(Icons.error_outline, color: AppTheme.textLight),
                    ),
                  ),
                ),
                
                // 2. Cinematic Gradient Overlay (Darker at bottom)
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppTheme.textDark.withValues(alpha: 0.2),
                        AppTheme.textDark.withValues(alpha: 0.8),
                        AppTheme.textDark.withValues(alpha: 0.95),
                      ],
                      stops: const [0.0, 0.4, 0.8, 1.0],
                    ),
                  ),
                ),
                
                // 3. Top Right: Rating Badge (Glassmorphism)
                Positioned(
                  top: 12,
                  right: 12,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.textDark.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppTheme.surface.withValues(alpha: 0.2), width: 0.5),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              widget.rating,
                              style: const TextStyle(
                                color: AppTheme.surface,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // 4. Bottom Content
                Positioned(
                  bottom: 16,
                  left: 16,
                  right: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title
                      Text(
                        widget.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppTheme.surface,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.2,
                          height: 1.2,
                        ),
                      ),
                      
                      const SizedBox(height: 8),
                      
                      // Genre and Action Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Genre Pill
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: genreColor.withValues(alpha: 0.2),
                              border: Border.all(color: genreColor.withValues(alpha: 0.5), width: 1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              widget.genre,
                              style: TextStyle(
                                color: genreColor.withValues(alpha: 0.9),
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          
                          // Heart Icon removed per request
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ),
        ),
      ),
    );
  }
}

