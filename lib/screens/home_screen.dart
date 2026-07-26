import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_theme.dart';
import 'search_screen.dart';
import 'movie_detail_screen.dart';
import 'video_player_screen.dart';
import '../widgets/glass_circle_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentFeaturedPage = 0;
  final PageController _pageController = PageController();
  Timer? _bannerTimer;

  final List<Map<String, dynamic>> _featuredMovies = [
    {
      'title': 'The Paradise of Thorns',
      'subtitle': 'ดราม่า / ระทึกขวัญ  •  2024',
      'image':
          'https://i.pinimg.com/736x/c8/04/d2/c804d207272a23974f73779986711373.jpg',
      'rating': '4.9',
      'genre': 'ดราม่า',
    },
    {
      'title': 'Call Me by Your Name',
      'subtitle': 'โรแมนติก / ดราม่า  •  2017',
      'image':
          'https://i.pinimg.com/736x/01/8e/89/018e891731ea39faba28030f84847851.jpg',
      'rating': '4.8',
      'genre': 'โรแมนติก',
    },
    {
      'title': 'Colorful',
      'subtitle': 'อนิเมชัน / ดราม่า  •  2013',
      'image':
          'https://i.pinimg.com/736x/c5/d2/bf/c5d2bf74e30236e20b43834e4442e4bd.jpg',
      'rating': '4.9',
      'genre': 'อนิเมชัน',
    },
  ];

  final List<Map<String, dynamic>> _trendingMovies = [
    {
      'title': 'Forrest Gump',
      'image':
          'https://i.pinimg.com/736x/1d/0d/27/1d0d273a5c19f53fc4129fa33d1a922b.jpg',
      'rating': '4.8',
    },
    {
      'title': 'Up',
      'image':
          'https://i.pinimg.com/1200x/a4/39/2f/a4392f82dc20b983a8787a6576291211.jpg',
      'rating': '4.9',
    },
    {
      'title': 'The Terminal',
      'image':
          'https://i.pinimg.com/736x/24/67/8d/24678d5ed177aaf523dc290b48574642.jpg',
      'rating': '4.7',
    },
    {
      'title': 'E.T. the Extra-Terrestrial',
      'image':
          'https://i.pinimg.com/1200x/ab/4b/b3/ab4bb32aecfcdbb2c8a94833a2bdb9d5.jpg',
      'rating': '4.8',
    },
  ];

  final List<Map<String, dynamic>> _popularSeries = [
    {
      'title': 'Theory of Love',
      'image':
          'https://i.pinimg.com/736x/10/11/d9/1011d9d06289b12026ed7203c4230e71.jpg',
      'rating': '4.8',
    },
    {
      'title': 'Girl From Nowhere',
      'image':
          'https://i.pinimg.com/736x/c3/62/04/c3620443202b4a45bc2206ad39ed70e6.jpg',
      'rating': '4.9',
    },
    {
      'title': 'Alice in Borderland',
      'image':
          'https://i.pinimg.com/736x/5c/97/d5/5c97d5ef78bcecdd2730660dc47a91b2.jpg',
      'rating': '4.8',
    },
    {
      'title': 'Stranger Things',
      'image':
          'https://i.pinimg.com/1200x/9c/18/ec/9c18ecb01e468fe9265a2327103b846a.jpg',
      'rating': '4.9',
    },
  ];

  final List<Map<String, dynamic>> _exclusiveMovies = [
    {
      'title': 'PRINCESS MONONOKE',
      'image':
          'https://i.pinimg.com/736x/3e/9d/87/3e9d87364b8e499c4094e1e105bef65b.jpg',
    },
    {
      'title': 'เด็กใหม่',
      'image':
          'https://i.pinimg.com/1200x/5a/69/de/5a69de90ec558135c6598309a878fbff.jpg',
    },
    {
      'title': 'วิมานหนาม',
      'image':
          'https://i.pinimg.com/1200x/4d/29/6a/4d296a77c4a19826e72923b5d5909714.jpg',
    },
  ];

  final List<Map<String, dynamic>> _cartoonMovies = [
    {
      'title': 'Spirited Away',
      'image':
          'https://images.unsplash.com/photo-1578632767115-351597cf2477?w=300&q=80',
      'rating': '4.9',
    },
    {
      'title': 'My Neighbor',
      'image':
          'https://images.unsplash.com/photo-1607604276583-eef5d076aa5f?w=300&q=80',
      'rating': '4.8',
    },
    {
      'title': 'Moving Castle',
      'image':
          'https://images.unsplash.com/photo-1541562232579-512a21360020?w=300&q=80',
      'rating': '4.7',
    },
  ];

  final List<Map<String, dynamic>> _animationMovies = [
    {
      'title': 'The Garden of Words',
      'image':
          'https://i.pinimg.com/1200x/6c/4d/65/6c4d655efa6d2b2535b416c3fc47e62a.jpg',
      'rating': '4.8',
    },
    {
      'title': 'Suzume',
      'image':
          'https://i.pinimg.com/736x/bc/41/5d/bc415d567001b2f23c13c88cf01489c4.jpg',
      'rating': '4.9',
    },
    {
      'title': 'Grave of the Fireflies',
      'image':
          'https://i.pinimg.com/736x/3e/0d/4a/3e0d4a5d53df59569758d329c593ccb0.jpg',
      'rating': '4.8',
    },
  ];

  @override
  void initState() {
    super.initState();
    _bannerTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_pageController.hasClients) {
        int nextPage = _currentFeaturedPage + 1;
        if (nextPage >= _featuredMovies.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.fastOutSlowIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: SafeArea(bottom: false, child: _buildHeader()),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 12)),
          SliverToBoxAdapter(child: _buildHeroCarousel()),
          SliverToBoxAdapter(child: const SizedBox(height: 32)),

          SliverToBoxAdapter(
            child: _buildSectionHeader(
              title: 'มาใหม่ล่าสุด',
              icon: Icons.local_fire_department_rounded,
              iconColor: Colors.orange,
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 16)),
          SliverToBoxAdapter(child: _buildMovieScroll(_trendingMovies)),
          SliverToBoxAdapter(child: const SizedBox(height: 32)),

          SliverToBoxAdapter(
            child: _buildSectionHeader(
              title: 'กำลังฮิตตอนนี้',
              icon: Icons.star_rounded,
              iconColor: Colors.redAccent,
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 16)),
          SliverToBoxAdapter(child: _buildLargeMovieScroll(_exclusiveMovies)),
          SliverToBoxAdapter(child: const SizedBox(height: 32)),

          SliverToBoxAdapter(
            child: _buildSectionHeader(
              title: 'ซีรีส์ยอดนิยม',
              icon: Icons.auto_awesome_rounded,
              iconColor: Colors.amber.shade600,
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 16)),
          SliverToBoxAdapter(child: _buildMovieScroll(_popularSeries)),
          SliverToBoxAdapter(child: const SizedBox(height: 32)),

          SliverToBoxAdapter(
            child: _buildSectionHeader(
              title: 'อนิเมชันที่ห้ามพลาด',
              icon: Icons.brush_rounded,
              iconColor: Colors.purpleAccent,
            ),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 16)),
          SliverToBoxAdapter(child: _buildMovieScroll(_animationMovies)),
          SliverToBoxAdapter(
            child: const SizedBox(height: 140),
          ), // Bottom spacing
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'Set',
                style: TextStyle(
                  color: AppTheme.textDark,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.0,
                ),
              ),
              Text(
                'Flix',
                style: TextStyle(
                  color: AppTheme.accent,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.0,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppTheme.accent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildCircleIconButton(
                icon: Icons.search_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(width: 12),
              _buildCircleIconButton(
                icon: Icons.notifications_outlined,
                hasBadge: true,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('ไม่มีการแจ้งเตือนใหม่'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircleIconButton({
    required IconData icon,
    required VoidCallback onTap,
    bool hasBadge = false,
  }) {
    // ✅ Checklist 21: GestureDetector
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Icon(icon, color: AppTheme.textDark, size: 22),
            if (hasBadge)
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
    );
  }

  Widget _buildHeroCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 460,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentFeaturedPage = index;
              });
            },
            itemCount: _featuredMovies.length,
            itemBuilder: (context, index) {
              final movie = _featuredMovies[index];
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.25)).clamp(0.0, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 400,
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: child,
                    ),
                  );
                },
                child: _buildHeroCard(movie),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_featuredMovies.length, (index) {
            final isSelected = _currentFeaturedPage == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isSelected ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.accent : AppTheme.divider,
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildHeroCard(Map<String, dynamic> movie) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const MovieDetailScreen(),
            settings: RouteSettings(
              arguments: {
                'title': movie['title'],
                'imageUrl': movie['image'],
                'genre': movie['genre'],
                'rating': movie['rating'],
              },
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 30,
                    spreadRadius: 5,
                    offset: const Offset(0, 15),
                  ),
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 10,
                    spreadRadius: 0,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      movie['image'] as String,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Shimmer.fromColors(
                          baseColor: AppTheme.divider,
                          highlightColor: AppTheme.surface,
                          child: Container(color: AppTheme.surface),
                        );
                      },
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.2),
                            Colors.black.withValues(alpha: 0.8),
                          ],
                          stops: const [0.4, 0.7, 1.0],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 40,
                      left: 24,
                      right: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppTheme.accent,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'ยอดนิยม',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                movie['genre'] as String,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            movie['title'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            movie['subtitle'] as String,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: -28,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MovieDetailScreen(),
                        settings: RouteSettings(
                          arguments: {
                            'title': movie['title'],
                            'imageUrl': movie['image'],
                            'genre': movie['genre'],
                            'rating': movie['rating'],
                          },
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3.5),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 28,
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

  Widget _buildSectionHeader({
    required String title,
    required IconData icon,
    required Color iconColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textDark,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildMovieScroll(List<Map<String, dynamic>> movies) {
    return SizedBox(
      height: 240,
      // ✅ Checklist 19: ListView
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MovieDetailScreen(),
                    settings: RouteSettings(
                      arguments: {
                        'title': movie['title'],
                        'imageUrl': movie['image'],
                      },
                    ),
                  ),
                );
              },
              child: SizedBox(
                width: 140,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ✅ Checklist 7: Expanded
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(
                                movie['image'] as String,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Shimmer.fromColors(
                                        baseColor: AppTheme.divider,
                                        highlightColor: AppTheme.surface,
                                        child: Container(
                                          color: AppTheme.surface,
                                        ),
                                      );
                                    },
                              ),
                              Positioned(
                                top: 12,
                                right: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.star_rounded,
                                        color: Colors.amber,
                                        size: 14,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        movie['rating'] as String,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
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
                    const SizedBox(height: 12),
                    Text(
                      movie['title'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppTheme.textDark,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLargeMovieScroll(List<Map<String, dynamic>> movies) {
    return SizedBox(
      height: 280, // Taller height for Netflix-style exclusive posters
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MovieDetailScreen(),
                    settings: RouteSettings(
                      arguments: {
                        'title': movie['title'],
                        'imageUrl': movie['image'],
                      },
                    ),
                  ),
                );
              },
              child: SizedBox(
                width: 180, // Wider width for larger aspect ratio
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          movie['image'] as String,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Shimmer.fromColors(
                              baseColor: AppTheme.divider,
                              highlightColor: AppTheme.surface,
                              child: Container(color: AppTheme.surface),
                            );
                          },
                        ),
                        // Gradient to make title readable
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.8),
                              ],
                              stops: const [0.0, 0.6, 1.0],
                            ),
                          ),
                        ),
                        // Title overlay
                        Positioned(
                          bottom: 16,
                          left: 16,
                          right: 16,
                          child: Text(
                            movie['title'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                              shadows: [
                                Shadow(
                                  color: Colors.black54,
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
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
            ),
          );
        },
      ),
    );
  }
}
