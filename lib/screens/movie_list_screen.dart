import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../widgets/movie_card.dart';

class MovieListScreen extends StatefulWidget {
  final String title;
  final List<Map<String, String>> movies;

  const MovieListScreen({super.key, required this.title, required this.movies});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen>
    with SingleTickerProviderStateMixin {
  int _currentPage = 0;
  final int _itemsPerPage = 6;
  late final List<Map<String, String>> _extendedMovies;
  late final int _totalPages;

  late AnimationController _shakeController;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnimation =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 0.0, end: -8.0), weight: 1),
          TweenSequenceItem(tween: Tween(begin: -8.0, end: 8.0), weight: 1),
          TweenSequenceItem(tween: Tween(begin: 8.0, end: -8.0), weight: 1),
          TweenSequenceItem(tween: Tween(begin: -8.0, end: 8.0), weight: 1),
          TweenSequenceItem(tween: Tween(begin: 8.0, end: 0.0), weight: 1),
        ]).animate(
          CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
        );
    // Generate a larger list for demonstration
    _extendedMovies = [
      ...widget.movies,
      ...widget.movies,
      ...widget.movies,
      ...widget.movies,
      ...widget.movies,
    ];
    _totalPages = (_extendedMovies.length / _itemsPerPage).ceil();
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final startIndex = _currentPage * _itemsPerPage;
    final endIndex = (startIndex + _itemsPerPage > _extendedMovies.length)
        ? _extendedMovies.length
        : startIndex + _itemsPerPage;
    final currentPageItems = _extendedMovies.sublist(startIndex, endIndex);

    return Scaffold(
      backgroundColor: AppTheme.background,
      // ✅ Checklist 15: AppBar และ UI
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Get.back(),
        ),
        // ✅ Checklist 16: PreferredSize
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: AppTheme.divider,
            height: 1.0,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(24),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 180,
                    mainAxisSpacing: 24,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.55,
                  ),
                  itemCount: currentPageItems.length,
                  itemBuilder: (context, index) {
                    final movie = currentPageItems[index];
                    return MovieCard(
                      title: movie['title'] ?? '',
                      imageUrl: movie['image'] ?? '',
                      genre: movie['genre'] ?? 'แอคชั่น',
                      rating: movie['rating'] ?? '4.8',
                    );
                  },
                ),
              ),
              // Pagination controls
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // ✅ Checklist 23: ElevatedButton
                    ElevatedButton.icon(
                      onPressed: _currentPage > 0 ? _prevPage : null,
                      icon: const Icon(Icons.arrow_back_rounded, size: 18),
                      label: const Text('ก่อนหน้า'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: AppTheme.divider,
                        disabledForegroundColor: AppTheme.textLight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'หน้า ',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textMedium,
                          ),
                        ),
                        AnimatedBuilder(
                          animation: _shakeAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(_shakeAnimation.value, 0),
                              child: child,
                            );
                          },
                          child: SizedBox(
                            width: 48,
                            height: 36,
                            child: TextField(
                              key: ValueKey(
                                _currentPage,
                              ), // Force rebuild to update initial text if page changes externally
                              controller: TextEditingController(
                                text: '${_currentPage + 1}',
                              ),
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                color: AppTheme.textDark,
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                contentPadding: EdgeInsets.zero,
                                filled: true,
                                fillColor: AppTheme.surface,
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: AppTheme.divider,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: AppTheme.accent,
                                  ),
                                ),
                              ),
                              onSubmitted: (value) {
                                final int? page = int.tryParse(value);
                                if (page != null) {
                                  if (page > _totalPages || page < 1) {
                                    HapticFeedback.vibrate();
                                    _shakeController.forward(from: 0.0);
                                    setState(() {
                                      _currentPage = (page > _totalPages)
                                          ? _totalPages - 1
                                          : 0;
                                    });
                                  } else {
                                    setState(() {
                                      _currentPage = page - 1;
                                    });
                                  }
                                }
                              },
                            ),
                          ),
                        ),
                        Text(
                          ' จาก $_totalPages',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textMedium,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _currentPage < _totalPages - 1
                          ? _nextPage
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accent,
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: AppTheme.divider,
                        disabledForegroundColor: AppTheme.textLight,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('ถัดไป'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded, size: 18),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
