import 'package:get/get.dart';

class WatchlistController extends GetxController {
  var watchlist = <Map<String, dynamic>>[].obs;

  void toggleFavorite(Map<String, dynamic> movie) {
    if (isFavorite(movie['title'])) {
      watchlist.removeWhere((item) => item['title'] == movie['title']);
    } else {
      watchlist.add(movie);
    }
  }

  bool isFavorite(String title) {
    return watchlist.any((item) => item['title'] == title);
  }
}
