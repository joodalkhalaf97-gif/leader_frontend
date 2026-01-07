class CartService {
  final List<String> _items = [];

  List<String> get items => _items;

  void addToCart(String item) {
    _items.add(item);
  }

  void removeFromCart(String item) {
    _items.remove(item);
  }

  void clearCart() {
    _items.clear();
  }
}
