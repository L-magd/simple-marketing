import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'product_provider.dart';

class CartScreen extends StatelessWidget {
	const CartScreen({super.key});

	@override
	Widget build(BuildContext context) {
		final provider = Provider.of<ProductProvider>(context);

		return Scaffold(
			appBar: AppBar(
				title: const Text('Cart'),
			),
			body: Column(
				children: [
					Expanded(
						child: provider.cartProducts.isEmpty
								? const Center(
							child: Text('Cart is empty'),
						)
								: ListView.builder(
							itemCount: provider.cartProducts.length,
							itemBuilder: (context, index) {
								final product = provider.cartProducts[index];

								return Card(
									margin: const EdgeInsets.all(10),
									child: ListTile(
										title: Text(product.name),
										subtitle: Text(
											'Price: \$${product.price} | Quantity: ${product.quantity}',
										),
										trailing: Row(
											mainAxisSize: MainAxisSize.min,
											children: [
												IconButton(
													icon: const Icon(Icons.remove),
													onPressed: () {
														provider.decreaseQuantity(product.id);
													},
												),
												IconButton(
													icon: const Icon(Icons.add),
													onPressed: () {
														provider.increaseQuantity(product.id);
													},
												),
												IconButton(
													icon: const Icon(Icons.delete),
													onPressed: () {
														provider.removeFromCart(product.id);
													},
												),
											],
										),
									),
								);
							},
						),
					),
					Padding(
						padding: const EdgeInsets.all(20),
						child: Text(
							'Total Price: \$${provider.totalPrice.toStringAsFixed(2)}',
							style: const TextStyle(
								fontSize: 20,
								fontWeight: FontWeight.bold,
							),
						),
					),
				],
			),
		);
	}
}