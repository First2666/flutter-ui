import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../widgets/netflix_movie_card.dart';
import '../theme/app_theme.dart';
import 'movie_detail_screen.dart';
import 'video_player_screen.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  late VideoPlayerController _videoController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    // Using a sample video URL (Butterfly)
    _videoController = VideoPlayerController.networkUrl(
      Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4')
    )..initialize().then((_) {
        if (mounted) {
          setState(() {
            _isVideoInitialized = true;
          });
          _videoController.setVolume(0); // Mute for autoplay
          _videoController.setLooping(true);
          _videoController.play();
        }
      });
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background, // Light mode to match SetFlix
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── CUSTOM HEADER ───
              _buildCustomHeader(),
              
              const SizedBox(height: 20),

              // ─── HERO SECTION (Continue Watching with Video) ───
              _buildHeroSection(),
              
              const SizedBox(height: 28),

              // ─── SECTION 1: Liked Movies ───
              _buildSectionTitle('รายการทีวีและภาพยนตร์ที่คุณถูกใจ'),
              const SizedBox(height: 12),
              _buildLikedMoviesRow(),

              const SizedBox(height: 32),

              // ─── SECTION 2: My List ───
              _buildSectionTitleWithSeeAll('รายการของฉัน', () {}),
              const SizedBox(height: 12),
              _buildMyListRow(),

              const SizedBox(height: 32),

              // ─── SECTION 3: Watched Trailers ───
              _buildSectionTitle('ตัวอย่างที่ดูแล้ว'),
              const SizedBox(height: 12),
              _buildWatchedTrailersRow(),
            ],
          ),
        ),
      ),
    );
  }

  // ─── HEADER ───
  Widget _buildCustomHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          // Profile Pic
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.divider, width: 2),
            ),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
          ),
          const SizedBox(width: 8),
          
          // Name and Dropdown
          const Text(
            'Ex',
            style: TextStyle(
              color: AppTheme.textDark,
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const Icon(Icons.arrow_drop_down_rounded, color: AppTheme.textDark, size: 28),
          
          const Spacer(),
          
          // Action Icons
          IconButton(
            icon: const Icon(Icons.file_download_outlined, color: AppTheme.textDark, size: 28),
            onPressed: () {},
          ),
          const SizedBox(width: 4),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppTheme.textDark, size: 28),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // ─── HERO SECTION ───
  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 200, // Slightly taller for video
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black, // Fallback color
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Video Player or Loading State
              if (_isVideoInitialized)
                FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _videoController.value.size.width,
                    height: _videoController.value.size.height,
                    child: VideoPlayer(_videoController),
                  ),
                )
              else
                Image.network(
                  'https://images.unsplash.com/photo-1626814026160-2237a95fc5a0?w=600&q=80',
                  fit: BoxFit.cover,
                ),

              // 2. Gradient Overlay for text readability
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.4),
                      Colors.black.withOpacity(0.9),
                    ],
                  ),
                ),
              ),

              // 3. UI Controls
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.accent,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'ตัวอย่าง',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Tears of Steel',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              // Pause background video
                              _videoController.pause();
                              
                              // Navigate to fullscreen player
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VideoPlayerScreen(
                                    videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
                                    title: 'Butterfly (Sample)',
                                  ),
                                ),
                              ).then((_) {
                                // Resume background video when returning
                                if (mounted) {
                                  _videoController.play();
                                  setState(() {});
                                }
                              });
                            },
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              color: AppTheme.textDark,
                            ),
                            label: const Text(
                              'เล่น',
                              style: TextStyle(color: AppTheme.textDark, fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppTheme.textDark,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.add_rounded, color: Colors.white),
                            onPressed: () {},
                          ),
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
    );
  }

  // ─── SECTION TITLES ───
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textDark,
          fontSize: 20,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildSectionTitleWithSeeAll(String title, VoidCallback onSeeAllPressed) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.textDark,
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          GestureDetector(
            onTap: onSeeAllPressed,
            child: const Row(
              children: [
                Text(
                  'ดูทั้งหมด',
                  style: TextStyle(
                    color: AppTheme.accent,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: AppTheme.accent, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── HORIZONTAL ROWS ───
  Widget _buildLikedMoviesRow() {
    final List<String> images = [
      'https://images.unsplash.com/photo-1626814026160-2237a95fc5a0?w=300&q=80', // Proxy for Avatar/Squid Game
      'https://images.unsplash.com/photo-1577741314755-048d8525d31e?w=300&q=80', // Proxy for Hell's Paradise
      'https://images.unsplash.com/photo-1580477651528-5e88417537b8?w=300&q=80', // Proxy for Anime
    ];

    return SizedBox(
      height: 230, // Taller because it includes the share button
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16, right: 4),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return NetflixMovieCard(
            imageUrl: images[index],
            showShareButton: true,
            onSharePressed: () {
              // Share logic
            },
          );
        },
      ),
    );
  }

  Widget _buildMyListRow() {
    final List<String> images = [
      'https://images.unsplash.com/photo-1580477651528-5e88417537b8?w=300&q=80', // Same as Anime above
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
      'https://images.unsplash.com/photo-1500534314209-a25ddb2bd429?w=300&q=80',
    ];

    return SizedBox(
      height: 180, // Shorter, no share button
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16, right: 4),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return NetflixMovieCard(
            imageUrl: images[index],
            showShareButton: false,
          );
        },
      ),
    );
  }

  Widget _buildWatchedTrailersRow() {
    final List<String> images = [
      'https://images.unsplash.com/photo-1554525892-2bf23cc25dd7?w=300&q=80', // Proxy for Way of the Househusband
      'https://images.unsplash.com/photo-1618336753974-aae8e04506aa?w=300&q=80', // Proxy for KPOP
      'https://images.unsplash.com/photo-1635805737707-575885ab0820?w=300&q=80',
    ];

    return SizedBox(
      height: 180, // Shorter, no share button
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16, right: 4),
        itemCount: images.length,
        itemBuilder: (context, index) {
          return NetflixMovieCard(
            imageUrl: images[index],
            showShareButton: false,
          );
        },
      ),
    );
  }
}
