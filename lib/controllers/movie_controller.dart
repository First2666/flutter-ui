import 'package:get/get.dart';

class MovieController extends GetxController {
  var myFavoriteList = <String>[].obs;

  void toggleFavorite(String movieId) {
    if (myFavoriteList.contains(movieId)) {
      myFavoriteList.remove(movieId);
    } else {
      myFavoriteList.add(movieId);
    }
  }

  bool isFavorite(String movieId) {
    return myFavoriteList.contains(movieId);
  }
}
