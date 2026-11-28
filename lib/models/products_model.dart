class ProductModel {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      name: json['name'] as String,
      price: json['price'] as num,
      image: json['image'] as String,
      description: json['description'] as String,
    );
  }
}

class CartItemModel {
  final int id;
  final int productId;
  final String name;
  final num price;
  final String image;
  final int quantity;

  const CartItemModel({
    required this.id,
    required this.productId,
    required this.name,
    required this.price,
    required this.image,
    required this.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'] as int,
      productId: json['productId'] as int,
      name: json['productName'] as String,
      price: json['price'] as num,
      image: json['image'] as String,
      quantity: json['quantity'] as int,
    );
  }
}

class ProductsModel {
  final List<ProductModel> products;

  ProductsModel({required this.products});

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    final tempList = json['data']
        .map<ProductModel>((product) => ProductModel.fromJson(product))
        .toList();

    return ProductsModel(products: tempList);
  }
}

class CartModel {
  final List<CartItemModel> cartItems;

  CartModel({required this.cartItems});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final tempList = json['data']
        .map<CartItemModel>((cartItem) => CartItemModel.fromJson(cartItem))
        .toList();

    return CartModel(cartItems: tempList);
  }
}
