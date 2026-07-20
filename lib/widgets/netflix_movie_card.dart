import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NetflixMovieCard extends StatelessWidget {
  final String imageUrl;
  final bool showShareButton;
  final VoidCallback? onSharePressed;

  const NetflixMovieCard({
    super.key,
    required this.imageUrl,
    this.showShareButton = false,
    this.onSharePressed,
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
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.textDark.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppTheme.surface,
                    child: const Icon(Icons.error_outline, color: AppTheme.textLight),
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
