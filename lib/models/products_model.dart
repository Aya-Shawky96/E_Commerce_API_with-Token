class ProductsModel {
  List<dynamic> products;

  ProductsModel({required this.products});

  factory ProductsModel.fromJson(Map<String, dynamic> json) {

    List<dynamic> fullData = json["data"].map((item) {
      return {
        "id": item["id"],
        "productId": item["productId"],
        "name": item["name"] ?? item["productName"],
        "price": item["price"],
        "image": item["image"],
        "description": item["description"],
        "quantity": item["quantity"] ?? 1,
      };
    }).toList();

    return ProductsModel(products: fullData);
  }
}