import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../theme/app_theme.dart';
import '../widgets/movie_card.dart';
import '../widgets/glass_circle_button.dart';
import 'search_screen.dart';
import 'movie_list_screen.dart';
import 'video_player_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedChip = 0;
  final List<Map<String, dynamic>> _chips = [
    {'name': 'ทั้งหมด', 'color': AppTheme.accent},
    {'name': 'ยอดนิยม', 'color': Colors.orange},
    {'name': 'แอ็กชัน', 'color': Colors.red},
    {'name': 'ดราม่า', 'color': Colors.purple},
    {'name': 'ไซไฟ', 'color': Colors.teal},
    {'name': 'ตลก', 'color': Colors.amber.shade700},
  ];

  final List<Map<String, String>> _trendingMovies = [
    {
      'title': 'The Silent Sea',
      'genre': 'Sci-Fi',
      'rating': '4.9',
      'image':
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
    },
    {
      'title': 'House of Dragon',
      'genre': 'Fantasy',
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=300&q=80',
    },
    {
      'title': 'The Enigma',
      'genre': 'Thriller',
      'rating': '4.8',
      'image':
          'https://images.unsplash.com/photo-1446776877081-d282a0f896e2?w=300&q=80',
    },
    {
      'title': 'Shadow Spy',
      'genre': 'Action',
      'rating': '4.6',
      'image':
          'https://images.unsplash.com/photo-1478720568477-152d9b164e26?w=300&q=80',
    },
    {
      'title': 'Before Sunrise',
      'genre': 'Romance',
      'rating': '4.5',
      'image':
          'https://images.unsplash.com/photo-1485846234645-a62644f84728?w=300&q=80',
    },
  ];

  final List<Map<String, String>> _newMovies = [
    {
      'title': 'Forgotten Kingdom',
      'genre': 'Fantasy',
      'rating': '4.8',
      'image':
          'https://images.unsplash.com/photo-1518676590629-3dcbd9c5a5c9?w=300&q=80',
    },
    {
      'title': 'Fire in the Heart',
      'genre': 'Drama',
      'rating': '4.6',
      'image':
          'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=300&q=80',
    },
    {
      'title': 'Doomsday',
      'genre': 'Action',
      'rating': '4.7',
      'image':
          'https://images.unsplash.com/photo-1504701954957-2010ec3bcec1?w=300&q=80',
    },
    {
      'title': 'Deep Sea Secrets',
      'genre': 'Sci-Fi',
      'rating': '4.9',
      'image':
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=300&q=80',
    },
    {
      'title': 'Last Light',
      'genre': 'Romance',
      'rating': '4.4',
      'image':
          'https://images.unsplash.com/photo-1542204165-65bf26472b9b?w=300&q=80',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildHeader()),
              SliverToBoxAdapter(child: _buildChips()),
              SliverToBoxAdapter(child: _buildFeaturedBanner()),
              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  Icons.local_fire_department_rounded,
                  'กำลังฮิตตอนนี้',
                  _trendingMovies,
                  iconColor: Colors.orange,
                  iconBgColor: Colors.orange.withOpacity(0.15),
                ),
              ),
              SliverToBoxAdapter(child: _buildMovieRow(_trendingMovies)),
              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  Icons.auto_awesome_rounded,
                  'มาใหม่ล่าสุด',
                  _newMovies,
                  iconColor: Colors.amber.shade600,
                  iconBgColor: Colors.amber.withOpacity(0.15),
                ),
              ),
              SliverToBoxAdapter(child: _buildMovieRow(_newMovies)),
              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ),
        ),
      ),
    );
  }

  // ─── HEADER ───
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 4),
      child: Row(
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'Set',
                      style: TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.2,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.15),
                            offset: const Offset(1.5, 2),
                            blurRadius: 3,
                          ),
                          const Shadow(
                            color: Colors.white,
                            offset: Offset(-1, -1),
                            blurRadius: 1,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      'Flix',
                      style: TextStyle(
                        color: AppTheme.accent,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.2,
                        shadows: [
                          Shadow(
                            color: AppTheme.accent.withOpacity(0.4),
                            offset: const Offset(2, 3),
                            blurRadius: 6,
                          ),
                          Shadow(
                            color: AppTheme.accent.withOpacity(0.2),
                            offset: const Offset(0, 5),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: AppTheme.secondary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.secondary.withOpacity(0.5),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Search Icon
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.search_rounded, color: AppTheme.textDark, size: 22),
              onPressed: () {
                HapticFeedback.lightImpact();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
            ),
          ),
          const SizedBox(width: 10),
          // Notification
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                const Icon(
                  Icons.notifications_outlined,
                  size: 22,
                  color: AppTheme.textDark,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppTheme.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Avatar
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.accent.withOpacity(0.3),
                width: 2.5,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.network(
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&q=80',
                width: 44,
                height: 44,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── FILTER CHIPS ───
  Widget _buildChips() {
    return SizedBox(
      height: 58,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
        itemCount: _chips.length,
        itemBuilder: (context, i) {
          final selected = _selectedChip == i;
          final chipData = _chips[i];
          final Color chipColor = chipData['color'];

          return GestureDetector(
            onTap: () => setState(() => _selectedChip = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              alignment: const Alignment(
                0,
                0.15,
              ), // Shift slightly down to compensate for Thai font baseline
              decoration: BoxDecoration(
                color: selected ? chipColor : AppTheme.surface,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(
                  color: selected ? chipColor : AppTheme.divider,
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: chipColor.withOpacity(0.4),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
              ),
              child: Text(
                chipData['name'],
                style: TextStyle(
                  color: selected ? Colors.white : AppTheme.textMedium,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  height: 1.0,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── FEATURED BANNER ───
  Widget _buildFeaturedBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 30,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: SizedBox(
            height: 400,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  'https://images.unsplash.com/photo-1536440136628-849c177e76a1?w=800&q=80',
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.35, 0.75, 1.0],
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.55),
                        Colors.black.withOpacity(0.95),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badges
                      Row(
                        children: [
                          _infoBadge(
                            Icons.emoji_events_rounded,
                            'TOP 1',
                            Colors.blue.shade400,
                          ),
                          const SizedBox(width: 8),
                          _infoBadge(
                            Icons.movie_filter_rounded,
                            'Sci-Fi',
                            Colors.white,
                          ),
                          const SizedBox(width: 8),
                          _infoBadge(Icons.star_rounded, '8.7', Colors.amber),
                        ],
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'The Silent Sea',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.5,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Korean Series  •  2 ชม. 15 นาที  •  2021',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const VideoPlayerScreen(
                                      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
                                      title: 'The Silent Sea',
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.play_arrow_rounded,
                                color: Colors.white,
                              ),
                              label: const Text(
                                'เล่นเลย',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.secondary,
                                foregroundColor: Colors.white,
                                elevation: 8,
                                shadowColor: AppTheme.secondary.withOpacity(
                                  0.6,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          GlassCircleButton(
                            icon: Icons.add_rounded,
                            onTap: () {},
                          ),
                          const SizedBox(width: 10),
                          GlassCircleButton(
                            icon: Icons.info_outline_rounded,
                            onTap: () {},
                          ),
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
    );
  }

  Widget _infoBadge(IconData icon, String text, Color color) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(50),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.45),
            borderRadius: BorderRadius.circular(50),
            border: Border.all(color: color.withOpacity(0.6), width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 12),
              const SizedBox(width: 5),
              Text(
                text,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── SECTION HEADER ───
  Widget _buildSectionHeader(
    IconData icon,
    String title,
    List<Map<String, String>> movies, {
    Color iconColor = AppTheme.accent,
    Color iconBgColor = AppTheme.accentLight,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 16),
              ),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.textDark,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieListScreen(title: title, movies: movies),
                ),
              );
            },
            style: TextButton.styleFrom(
              backgroundColor: AppTheme.accentLight,
              foregroundColor: AppTheme.accent,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            child: const Text(
              'ดูทั้งหมด',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 12,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── MOVIE ROW ───
  Widget _buildMovieRow(List<Map<String, String>> movies) {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: movies.length,
        itemBuilder: (context, i) {
          final m = movies[i];
          return MovieCard(
            title: m['title']!,
            imageUrl: m['image']!,
            genre: m['genre']!,
            rating: m['rating']!,
          );
        },
      ),
    );
  }
}
