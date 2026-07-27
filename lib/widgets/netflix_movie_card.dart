import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../screens/movie_detail_screen.dart';

class NetflixMovieCard extends StatelessWidget {
  final String imageUrl;
  final bool showShareButton;
  final VoidCallback? onSharePressed;

  final double? progress;
  final bool showPlayIcon;

  const NetflixMovieCard({
    super.key,
    required this.imageUrl,
    this.showShareButton = false,
    this.onSharePressed,
    this.progress,
    this.showPlayIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120, // Similar to standard Netflix card width
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Movie Poster
          Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MovieDetailScreen(),
                    settings: RouteSettings(
                      arguments: {'title': 'ภาพยนตร์', 'imageUrl': imageUrl},
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.textDark.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: AppTheme.surface,
                        child: const Icon(Icons.error_outline, color: AppTheme.textLight),
                      ),
                    ),
                    if (showPlayIcon)
                      Container(
                        color: Colors.black.withValues(alpha: 0.3),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                              color: Colors.black.withValues(alpha: 0.5),
                            ),
                            child: const Icon(
                              Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
                    if (progress != null)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 4,
                          color: AppTheme.divider,
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: progress!.clamp(0.0, 1.0),
                            child: Container(color: AppTheme.accent),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              ),
            ),
          ),
          
          // Optional Share Button
          if (showShareButton) ...[
            const SizedBox(height: 8),
            InkWell(
              onTap: onSharePressed,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.send_rounded,
                      color: AppTheme.textMedium,
                      size: 14,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'แชร์',
                      style: TextStyle(
                        color: AppTheme.textMedium,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
