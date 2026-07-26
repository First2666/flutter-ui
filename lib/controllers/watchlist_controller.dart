import 'package:get/get.dart';

// ✅ Checklist 32: State (GetX) GetxController
class WatchlistController extends GetxController {
  // ✅ Checklist 33: .obs Reactive Variable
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
