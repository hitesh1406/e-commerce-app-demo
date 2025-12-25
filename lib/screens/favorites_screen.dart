import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorite_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final fav = context.watch<FavoriteProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: fav.items.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
        itemCount: fav.items.length,
        itemBuilder: (_, i) {
          final product = fav.items[i];
          return ListTile(
            leading: Image.network(product.image, width: 50),
            title: Text(product.title),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                fav.toggleFavorite(product);
              },
            ),
          );
        },
      ),
    );
  }
}
