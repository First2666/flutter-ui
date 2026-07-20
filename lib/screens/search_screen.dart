import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../widgets/movie_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _recommendedMovies = [
    {
      'title': 'The Dark Knight',
      'image': 'https://images.unsplash.com/photo-1509347528160-9a9e33742cdb?w=400&q=80',
      'genre': 'Action',
      'rating': '9.0',
    },
    {
      'title': 'Inception',
      'image': 'https://images.unsplash.com/photo-1440404653325-ab127d49abc1?w=400&q=80',
      'genre': 'Sci-Fi',
      'rating': '8.8',
    },
    {
      'title': 'Interstellar',
      'image': 'https://images.unsplash.com/photo-1419242902214-272b3f66ce7a?w=400&q=80',
      'genre': 'Sci-Fi',
      'rating': '8.6',
    },
    {
      'title': 'Parasite',
      'image': 'https://images.unsplash.com/photo-1598899134739-24c46f58b8c0?w=400&q=80',
      'genre': 'Thriller',
      'rating': '8.6',
    },
    {
      'title': 'Joker',
      'image': 'https://images.unsplash.com/photo-1508931134543-980b181dbb5b?w=400&q=80',
      'genre': 'Drama',
      'rating': '8.4',
    },
    {
      'title': 'Avenger',
      'image': 'https://images.unsplash.com/photo-1608889825103-eb5ed706fc64?w=400&q=80',
      'genre': 'Action',
      'rating': '8.4',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDark, size: 20),
          onPressed: () => Get.back(),
        ),
        title: TextField(
          controller: _searchController,
          autofocus: true,
          style: const TextStyle(fontSize: 16, color: AppTheme.textDark, fontWeight: FontWeight.w600),
          decoration: const InputDecoration(
            hintText: 'ค้นหาหนัง ซีรีส์ นักแสดง...',
            hintStyle: TextStyle(color: AppTheme.textLight, fontSize: 15),
            border: InputBorder.none,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.mic_none_rounded, color: AppTheme.textDark),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'หนังยอดฮิตแนะนำ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppTheme.textDark,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 0,
              runSpacing: 12,
              alignment: WrapAlignment.start,
              children: _recommendedMovies.map((movie) {
                return SizedBox(
                  height: 260,
                  child: MovieCard(
                    title: movie['title']!,
                    imageUrl: movie['image']!,
                    genre: movie['genre']!,
                    rating: movie['rating']!,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
