import 'package:flutter/material.dart';
import 'product.dart';

class ProductProvider extends ChangeNotifier {
	final List<Product> _products = [
		Product(
			id: '1',
			name: 'Laptop',
			price: 1000,
			image: 'https://via.placeholder.com/150',
		),
		Product(
			id: '2',
			name: 'Phone',
			price: 500,
			image: 'https://via.placeholder.com/150',
		),
		Product(
			id: '3',
			name: 'Headphones',
			price: 100,
			image: 'https://via.placeholder.com/150',
		),
	];

	List<Product> get products => _products;

	//////////////////////////////////////////////////////
	/// FAVORITES
	//////////////////////////////////////////////////////
	List<Product> get favoriteProducts {
		return _products.where((product) => product.isFavorite).toList();
	}

	void toggleFavorite(String id) {
		final product = _products.firstWhere((p) => p.id == id);

		product.isFavorite = !product.isFavorite;

		notifyListeners();
	}

	//////////////////////////////////////////////////////
	/// CART
	//////////////////////////////////////////////////////
	List<Product> get cartProducts {
		return _products.where((product) => product.quantity > 0).toList();
	}

	void addToCart(String id) {
		final product = _products.firstWhere((p) => p.id == id);

		product.quantity++;

		notifyListeners();
	}

	void increaseQuantity(String id) {
		final product = _products.firstWhere((p) => p.id == id);

		product.quantity++;

		notifyListeners();
	}

	void decreaseQuantity(String id) {
		final product = _products.firstWhere((p) => p.id == id);

		if (product.quantity > 0) {
			product.quantity--;
		}

		notifyListeners();
	}

	void removeFromCart(String id) {
		final product = _products.firstWhere((p) => p.id == id);

		product.quantity = 0;

		notifyListeners();
	}

	//////////////////////////////////////////////////////
	/// TOTAL PRICE
	//////////////////////////////////////////////////////
	double get totalPrice {
		double total = 0;

		for (var product in cartProducts) {
			total += product.price * product.quantity;
		}

		return total;
	}
}