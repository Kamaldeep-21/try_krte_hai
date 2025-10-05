import 'package:hive_flutter/hive_flutter.dart';
import 'package:recipeapp/model.dart';

class FavoritesService {
  final _box = Hive.box('favoritesBox');

  void addFavorite(RecipeModel recipe) {
    _box.put(recipe.applabel, recipe.appurl);
  }

  void removeFavorite(int recipeId) {
    _box.delete(recipeId);
  }

  List<RecipeModel> getFavorites() {
    return _box.values
        .map((e) => RecipeModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  bool isFavorite(int recipeId) {
    return _box.containsKey(recipeId);
  }
}
