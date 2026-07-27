import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../screens/movie_detail_screen.dart';

class TopTenCard extends StatelessWidget {
  final int rank;
  final String title;
  final String imageUrl;

  const TopTenCard({
    super.key,
    required this.rank,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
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
      child: Container(
        width: 170,
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            // Big Number
            Positioned(
              left: -5,
              bottom: -25,
              child: Stack(
                children: [
                  // Text stroke
                  Text(
                    rank.toString(),
                    style: TextStyle(
                      fontSize: 140,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -10,
                      foreground: Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 5
                        ..color = Colors.grey.shade500,
                    ),
                  ),
                  // Solid fill
                  Text(
                    rank.toString(),
                    style: const TextStyle(
                      fontSize: 140,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -10,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            // Movie Poster
            Positioned(
              right: 0,
              bottom: 10,
              top: 10,
              child: Hero(
                tag: 'top10_$title',
                child: Container(
                  width: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(4, 4),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
