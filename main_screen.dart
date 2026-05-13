import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'product_provider.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';

class MainScreen extends StatelessWidget {
	const MainScreen({super.key});

	@override
	Widget build(BuildContext context) {
		final provider = Provider.of<ProductProvider>(context);

		return Scaffold(
			appBar: AppBar(
				title: const Text('Products'),
				actions: [
					IconButton(
						icon: const Icon(Icons.favorite),
						onPressed: () {
							Navigator.push(
								context,
								MaterialPageRoute(
									builder: (_) => const FavoritesScreen(),
								),
							);
						},
					),
					IconButton(
						icon: const Icon(Icons.shopping_cart),
						onPressed: () {
							Navigator.push(
								context,
								MaterialPageRoute(
									builder: (_) => const CartScreen(),
								),
							);
						},
					),
				],
			),
			body: ListView.builder(
				itemCount: provider.products.length,
				itemBuilder: (context, index) {
					final product = provider.products[index];

					return Card(
						margin: const EdgeInsets.all(10),
						child: ListTile(
								leading: const Icon(
									Icons.shopping_bag,
									size: 40,
								),
							title: Text(product.name),
							subtitle: Text('\$${product.price}'),
							trailing: Row(
								mainAxisSize: MainAxisSize.min,
								children: [
									IconButton(
										icon: Icon(
											product.isFavorite
													? Icons.favorite
													: Icons.favorite_border,
											color: Colors.red,
										),
										onPressed: () {
											provider.toggleFavorite(product.id);
										},
									),
									IconButton(
										icon: const Icon(Icons.add_shopping_cart),
										onPressed: () {
											provider.addToCart(product.id);

											ScaffoldMessenger.of(context).showSnackBar(
												SnackBar(
													content: Text('${product.name} added to cart'),
												),
											);
										},
									),
								],
							),
						),
					);
				},
			),
		);
	}
}