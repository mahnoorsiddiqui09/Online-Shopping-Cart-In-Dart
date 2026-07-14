class Product {
  String name;
  double price;

  Product(this.name, this.price);
}

class Cart {
  List<Product> products = [];

  // Add product
  void addProduct(Product product) {
    products.add(product);
    print("${product.name} added to cart.");
  }

  // Remove product by name
  void removeProduct(String name) {
    products.removeWhere((product) => product.name == name);
    print("$name removed from cart.");
  }

  // Calculate total bill
  double calculateTotal() {
    double total = 0;

    for (var product in products) {
      total += product.price;
    }

    return total;
  }

  // Display bill
  void displayBill() {
    print("\n------ Shopping Cart ------");

    if (products.isEmpty) {
      print("Cart is empty.");
      return;
    }

    for (var product in products) {
      print("${product.name} - Rs. ${product.price}");
    }

    double total = calculateTotal();

    print("\nTotal Bill: Rs. $total");

    if (total > 10000) {
      double discount = total * 0.10;
      double finalBill = total - discount;

      print("Discount (10%): Rs. $discount");
      print("Final Bill: Rs. $finalBill");
    } else {
      print("No discount applied.");
    }
  }
}

void main() {
  Cart cart = Cart();

  // Add products
  cart.addProduct(Product("Laptop", 85000));
  cart.addProduct(Product("Mouse", 1500));
  cart.addProduct(Product("Keyboard", 2500));

  // Remove one product
  cart.removeProduct("Mouse");

  // Display final bill
  cart.displayBill();
}