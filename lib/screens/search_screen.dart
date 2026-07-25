import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../widgets/movie_card.dart';

class SearchScreen extends StatefulWidget {
  final String? initialGenre;
  const SearchScreen({super.key, this.initialGenre});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _pageController = TextEditingController();
  
  String _searchText = '';
  String _selectedGenre = 'ทั้งหมด';
  
  // Pagination State
  int _currentPage = 1;
  final int _itemsPerPage = 6;
  
  // Bottom Tab State
  int _currentBottomTabIndex = 0;
  
  // Animation Controller for Results Grid
  late AnimationController _gridAnimController;

  final List<String> _genres = [
    'ทั้งหมด', 
    'แอคชั่น', 
    'ไซไฟ', 
    'ระทึกขวัญ', 
    'ดราม่า',
    'คอมเมดี้',
    'โรแมนติก',
    'สยองขวัญ',
    'อนิเมชัน'
  ];

  final List<Map<String, String>> _recommendedMovies = [
    {'title': 'Forrest Gump', 'image': 'https://i.pinimg.com/736x/1d/0d/27/1d0d273a5c19f53fc4129fa33d1a922b.jpg', 'genre': 'ดราม่า', 'rating': '8.8'},
    {'title': 'Up', 'image': 'https://i.pinimg.com/1200x/a4/39/2f/a4392f82dc20b983a8787a6576291211.jpg', 'genre': 'อนิเมชัน', 'rating': '8.2'},
    {'title': 'The Terminal', 'image': 'https://i.pinimg.com/736x/24/67/8d/24678d5ed177aaf523dc290b48574642.jpg', 'genre': 'คอมเมดี้', 'rating': '7.4'},
    {'title': 'E.T. the Extra-Terrestrial', 'image': 'https://i.pinimg.com/1200x/ab/4b/b3/ab4bb32aecfcdbb2c8a94833a2bdb9d5.jpg', 'genre': 'ไซไฟ', 'rating': '7.8'},
    {'title': 'The Garden of Words', 'image': 'https://i.pinimg.com/1200x/6c/4d/65/6c4d655efa6d2b2535b416c3fc47e62a.jpg', 'genre': 'อนิเมชัน', 'rating': '7.5'},
    {'title': 'Suzume', 'image': 'https://i.pinimg.com/736x/bc/41/5d/bc415d567001b2f23c13c88cf01489c4.jpg', 'genre': 'อนิเมชัน', 'rating': '7.7'},
    {'title': 'Grave of the Fireflies', 'image': 'https://i.pinimg.com/736x/3e/0d/4a/3e0d4a5d53df59569758d329c593ccb0.jpg', 'genre': 'อนิเมชัน', 'rating': '8.5'},
    {'title': 'วิมานหนาม', 'image': 'https://i.pinimg.com/1200x/4d/29/6a/4d296a77c4a19826e72923b5d5909714.jpg', 'genre': 'ดราม่า', 'rating': '8.0'},
    {'title': 'Call Me by Your Name', 'image': 'https://images.unsplash.com/photo-1518609878373-06d740f60d8b?w=600&q=80', 'genre': 'โรแมนติก', 'rating': '7.9'},
    {'title': 'The Wind Rises', 'image': 'https://i.pinimg.com/736x/91/3d/8c/913d8c11e3b6d5f75f7142714210d738.jpg', 'genre': 'อนิเมชัน', 'rating': '7.7'},
    {'title': 'Princess Mononoke', 'image': 'https://i.pinimg.com/736x/3e/9d/87/3e9d87364b8e499c4094e1e105bef65b.jpg', 'genre': 'แอคชั่น', 'rating': '8.4'},
  ];

  final List<Map<String, String>> _seriesList = [
    {'title': 'Theory of Love', 'image': 'https://i.pinimg.com/736x/10/11/d9/1011d9d06289b12026ed7203c4230e71.jpg', 'genre': 'โรแมนติก', 'rating': '4.8'},
    {'title': 'Girl From Nowhere', 'image': 'https://i.pinimg.com/736x/c3/62/04/c3620443202b4a45bc2206ad39ed70e6.jpg', 'genre': 'ระทึกขวัญ', 'rating': '4.9'},
    {'title': 'Alice in Borderland', 'image': 'https://i.pinimg.com/736x/5c/97/d5/5c97d5ef78bcecdd2730660dc47a91b2.jpg', 'genre': 'ระทึกขวัญ', 'rating': '4.8'},
    {'title': 'Stranger Things', 'image': 'https://i.pinimg.com/1200x/9c/18/ec/9c18ecb01e468fe9265a2327103b846a.jpg', 'genre': 'ไซไฟ', 'rating': '4.9'},
  ];

  final List<Map<String, String>> _actorsList = [
    {'title': 'Leonardo DiCaprio', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2d/LeoPTABFI191125-28_%28cropped%29.jpg/500px-LeoPTABFI191125-28_%28cropped%29.jpg', 'genre': 'นักแสดง', 'rating': '9.9'},
    {'title': 'Scarlett Johansson', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ad/Scarlett_Johansson-8588.jpg/500px-Scarlett_Johansson-8588.jpg', 'genre': 'นักแสดง', 'rating': '9.8'},
    {'title': 'Tom Hardy', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Tom_Hardy_%2841869508740%29.jpg/500px-Tom_Hardy_%2841869508740%29.jpg', 'genre': 'นักแสดง', 'rating': '9.5'},
    {'title': 'Margot Robbie', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/7/70/Margot_Robbie_at_the_Paris_premiere_of_%22Wuthering_Heights%22.jpg/500px-Margot_Robbie_at_the_Paris_premiere_of_%22Wuthering_Heights%22.jpg', 'genre': 'นักแสดง', 'rating': '9.7'},
    {'title': 'Cillian Murphy', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/ed/Cillian_Murphy_at_the_London_premier_of_Steve_in_September_2025_%28cropped%29.jpg/500px-Cillian_Murphy_at_the_London_premier_of_Steve_in_September_2025_%28cropped%29.jpg', 'genre': 'นักแสดง', 'rating': '9.8'},
    {'title': 'Zendaya', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Zendaya-byPhilipRomano.jpg/500px-Zendaya-byPhilipRomano.jpg', 'genre': 'นักแสดง', 'rating': '9.6'},
    {'title': 'Brad Pitt', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/9/90/Brad_Pitt-69858.jpg/500px-Brad_Pitt-69858.jpg', 'genre': 'นักแสดง', 'rating': '9.7'},
    {'title': 'Anya Taylor-Joy', 'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/42/Anya_Taylor-Joy_at_the_2025_Toronto_International_Film_Festival._06_%28cropped%29.jpg/500px-Anya_Taylor-Joy_at_the_2025_Toronto_International_Film_Festival._06_%28cropped%29.jpg', 'genre': 'นักแสดง', 'rating': '9.5'},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialGenre != null) {
      _selectedGenre = widget.initialGenre!;
    }
    _pageController.text = _currentPage.toString();
    
    _gridAnimController = AnimationController(
      vsync: this, 
      duration: const Duration(milliseconds: 600),
    );
    _gridAnimController.forward();
    
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text.toLowerCase();
        _currentPage = 1;
        _pageController.text = _currentPage.toString();
        _triggerGridAnimation();
      });
    });
  }

  void _triggerGridAnimation() {
    _gridAnimController.reset();
    _gridAnimController.forward();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pageController.dispose();
    _gridAnimController.dispose();
    super.dispose();
  }

  // Get ALL filtered items
  List<Map<String, String>> get _allFilteredMovies {
    List<Map<String, String>> sourceList;
    if (_currentBottomTabIndex == 0) {
      sourceList = _recommendedMovies;
    } else if (_currentBottomTabIndex == 1) {
      sourceList = _seriesList;
    } else {
      sourceList = _actorsList;
    }
    
    return sourceList.where((movie) {
      final matchesSearch = movie['title']!.toLowerCase().contains(_searchText);
      if (_currentBottomTabIndex == 2) return matchesSearch;
      
      final matchesGenre = _selectedGenre == 'ทั้งหมด' || movie['genre'] == _selectedGenre;
      return matchesSearch && matchesGenre;
    }).toList();
  }
  
  // Calculate total pages
  int get _totalPages {
    final total = _allFilteredMovies.length;
    if (total == 0) return 1;
    return (total / _itemsPerPage).ceil();
  }

  // Get items for current page
  List<Map<String, String>> get _paginatedMovies {
    final allItems = _allFilteredMovies;
    final startIndex = (_currentPage - 1) * _itemsPerPage;
    
    if (startIndex >= allItems.length) return [];
    
    final endIndex = (startIndex + _itemsPerPage < allItems.length) 
        ? startIndex + _itemsPerPage 
        : allItems.length;
        
    return allItems.sublist(startIndex, endIndex);
  }

  String get _getSectionTitle {
    if (_currentBottomTabIndex == 2) return 'ผลการค้นหานักแสดง';
    final type = _currentBottomTabIndex == 0 ? 'ภาพยนตร์' : 'ซีรีส์';
    if (_selectedGenre != 'ทั้งหมด') {
      return 'ผลการค้นหา$type $_selectedGenre';
    }
    return 'ผลการค้นหา$type';
  }

  void _changePage(int newPage) {
    if (newPage >= 1 && newPage <= _totalPages && newPage != _currentPage) {
      HapticFeedback.lightImpact();
      setState(() {
        _currentPage = newPage;
        _pageController.text = _currentPage.toString();
        _triggerGridAnimation();
      });
    }
  }

  void _submitPageInput(String value) {
    if (value.isEmpty) {
      _pageController.text = _currentPage.toString();
      return;
    }
    int? parsedPage = int.tryParse(value);
    if (parsedPage != null) {
      if (parsedPage < 1) parsedPage = 1;
      if (parsedPage > _totalPages) parsedPage = _totalPages;
      _changePage(parsedPage);
    } else {
      _pageController.text = _currentPage.toString();
    }
  }

  Color _getGenreColor(String genre) {
    switch (genre.toLowerCase()) {
      case 'ทั้งหมด': return AppTheme.accent;
      case 'action': return Colors.red;
      case 'comedy': return Colors.orange;
      case 'sci-fi': return Colors.teal;
      case 'drama': return Colors.purple;
      case 'romance': return Colors.pink;
      case 'thriller': return Colors.deepOrange;
      case 'horror': return Colors.red.shade900;
      case 'animation': return Colors.blue;
      default: return AppTheme.textDark;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          // Main Content
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                _buildModernSearchBar(),
                const SizedBox(height: 20),
                _buildSegmentedTabs(),
                const SizedBox(height: 20),
                _buildVibrantFilters(),
                const SizedBox(height: 24),
                _buildSectionHeader(),
                const SizedBox(height: 12),
                Expanded(
                  child: _paginatedMovies.isEmpty ? _buildEmptyState() : _buildAnimatedGrid(),
                ),
              ],
            ),
          ),
          
          // Floating Pagination
          if (_totalPages > 1)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 16,
              left: 24,
              right: 24,
              child: _buildFloatingPagination(),
            ),
        ],
      ),
    );
  }

  Widget _buildModernSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: AppTheme.textDark.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDark, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: AppTheme.surface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accent.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  const Icon(Icons.search_rounded, color: AppTheme.accent, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(fontSize: 16, color: AppTheme.textDark, fontWeight: FontWeight.w600),
                      decoration: InputDecoration(
                        hintText: 'ค้นหาหนัง ซีรีส์ นักแสดง...',
                        hintStyle: TextStyle(color: AppTheme.textLight, fontSize: 15),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  if (_searchText.isNotEmpty)
                    GestureDetector(
                      onTap: () => _searchController.clear(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.cancel_rounded, color: AppTheme.textLight, size: 20),
                      ),
                    ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('กำลังเปิดระบบค้นหาด้วยเสียง...'), behavior: SnackBarBehavior.floating),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppTheme.accent.withValues(alpha: 0.1),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                      ),
                      child: const Icon(Icons.mic_rounded, color: AppTheme.accent, size: 22),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentedTabs() {
    final tabs = ['ภาพยนตร์', 'ซีรีส์', 'นักแสดง'];
    final icons = [Icons.movie_creation_rounded, Icons.tv_rounded, Icons.person_search_rounded];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: AppTheme.textDark.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(26),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              top: 4,
              bottom: 4,
              left: 4 + (_currentBottomTabIndex * ((MediaQuery.of(context).size.width - 48 - 8) / 3)),
              width: (MediaQuery.of(context).size.width - 48 - 8) / 3,
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2)),
                  ],
                ),
              ),
            ),
            Positioned.fill(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: List.generate(tabs.length, (index) {
                  final isSelected = _currentBottomTabIndex == index;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() {
                          _currentBottomTabIndex = index;
                          _currentPage = 1;
                          _pageController.text = '1';
                          _triggerGridAnimation();
                        });
                      },
                      child: Container(
                        alignment: Alignment.center,
                        color: Colors.transparent,
                        child: AnimatedScale(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOutCubic,
                          scale: isSelected ? 1.05 : 1.0,
                          child: TweenAnimationBuilder<double>(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeOutCubic,
                            tween: Tween<double>(begin: 0, end: isSelected ? 1 : 0),
                            builder: (context, value, child) {
                              final iconColor = Color.lerp(AppTheme.textMedium, AppTheme.accent, value);
                              final textColor = Color.lerp(AppTheme.textMedium, AppTheme.textDark, value);
                              
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(icons[index], size: 16, color: iconColor),
                                  const SizedBox(width: 6),
                                  Text(
                                    tabs[index],
                                    style: TextStyle(
                                      color: textColor,
                                      fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVibrantFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: _genres.map((genre) {
          final isSelected = _selectedGenre == genre;
          final Color genreColor = _getGenreColor(genre);
          
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() {
                  _selectedGenre = genre;
                  _currentPage = 1;
                  _pageController.text = '1';
                  _triggerGridAnimation();
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? genreColor : AppTheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? genreColor : AppTheme.divider,
                    width: isSelected ? 0 : 1,
                  ),
                  boxShadow: isSelected
                      ? [BoxShadow(color: genreColor.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 6))]
                      : [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4, offset: const Offset(0, 2))],
                ),
                child: Text(
                  genre,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textMedium,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Text(
              _getSectionTitle,
              style: const TextStyle(
                color: AppTheme.textDark,
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${_allFilteredMovies.length} เรื่อง',
              style: const TextStyle(
                color: AppTheme.accent,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedGrid() {
    return GridView.builder(
      padding: const EdgeInsets.only(left: 24, right: 24, top: 8, bottom: 120),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.68,
        crossAxisSpacing: 16,
        mainAxisSpacing: 24,
      ),
      itemCount: _paginatedMovies.length,
      itemBuilder: (context, index) {
        final movie = _paginatedMovies[index];
        // Create staggered animation delay
        final delay = (index % _itemsPerPage) * 0.1;
        
        return AnimatedBuilder(
          animation: _gridAnimController,
          builder: (context, child) {
            // Calculate individual animation progress with delay
            double progress = (_gridAnimController.value - delay) / 0.5;
            progress = progress.clamp(0.0, 1.0);
            final curvedProgress = Curves.easeOutCubic.transform(progress);
            
            return Opacity(
              opacity: curvedProgress,
              child: Transform.translate(
                offset: Offset(0, 50 * (1 - curvedProgress)),
                child: child,
              ),
            );
          },
          child: MovieCard(
            title: movie['title']!,
            imageUrl: movie['image']!,
            genre: movie['genre']!,
            rating: movie['rating']!,
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 80, color: AppTheme.textLight.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          const Text(
            'ไม่พบผลลัพธ์',
            style: TextStyle(
              color: AppTheme.textMedium,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'ลองค้นหาด้วยคำอื่น หรือเลือกหมวดหมู่ใหม่',
            style: TextStyle(
              color: AppTheme.textLight,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingPagination() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: AppTheme.surface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppTheme.surface, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildPaginationNavButton(
                  icon: Icons.keyboard_arrow_left_rounded,
                  isActive: _currentPage > 1,
                  onTap: () => _changePage(_currentPage - 1),
                ),
                
                // Page Indicator
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppTheme.background,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTheme.divider),
                      ),
                      child: TextField(
                        controller: _pageController,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: AppTheme.accent),
                        decoration: const InputDecoration(border: InputBorder.none, contentPadding: EdgeInsets.only(bottom: 2)),
                        onSubmitted: _submitPageInput,
                        onTapOutside: (_) {
                          FocusScope.of(context).unfocus();
                          _submitPageInput(_pageController.text);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'จาก $_totalPages',
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppTheme.textMedium),
                    ),
                  ],
                ),
                
                _buildPaginationNavButton(
                  icon: Icons.keyboard_arrow_right_rounded,
                  isActive: _currentPage < _totalPages,
                  onTap: () => _changePage(_currentPage + 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaginationNavButton({required IconData icon, required bool isActive, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: isActive ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.accent.withValues(alpha: 0.1) : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isActive ? AppTheme.accent : AppTheme.textLight.withValues(alpha: 0.5),
          size: 28,
        ),
      ),
    );
  }
}
