import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'product_provider.dart';

class FavoritesScreen extends StatelessWidget {
	const FavoritesScreen({super.key});

	@override
	Widget build(BuildContext context) {
		final provider = Provider.of<ProductProvider>(context);

		return Scaffold(
			appBar: AppBar(
				title: const Text('Favorites'),
			),
			body: provider.favoriteProducts.isEmpty
					? const Center(
				child: Text('No favorite products'),
			)
					: ListView.builder(
				itemCount: provider.favoriteProducts.length,
				itemBuilder: (context, index) {
					final product = provider.favoriteProducts[index];

					return Card(
						margin: const EdgeInsets.all(10),
						child: ListTile(
							title: Text(product.name),
							subtitle: Text('\$${product.price}'),
							trailing: IconButton(
								icon: const Icon(Icons.delete),
								onPressed: () {
									provider.toggleFavorite(product.id);
								},
							),
						),
					);
				},
			),
		);
	}
}