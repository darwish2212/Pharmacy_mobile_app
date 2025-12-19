import 'item.dart'; 

class Cart {
  static final List<Item> _cartItems = [];

  static void addToCart(Item item) {
    _cartItems.add(item);
  }

  static List<Item> getCartItems() {
    return _cartItems;
  }

  static void clearCart() {
    _cartItems.clear();
  }

  static void removeItem(Item item) {
    _cartItems.remove(item);
  }
}
