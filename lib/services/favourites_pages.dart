import 'package:flutter/material.dart';
import 'package:recipeapp/services/favorites_class.dart';

class FavoritesPage extends StatelessWidget {
  final favService = FavoritesService();

  FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = favService.getFavorites();

    return Scaffold(
      appBar: AppBar(title: Text('My Favorites')),
      body: favorites.isEmpty
          ? Center(child: Text('No favorites yet'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final recipe = favorites[index];
                return ListTile(
                  leading: Image.network(recipe.imageUrl),
                  title: Text(recipe.title),
                );
              },
            ),
    );
  }
}
