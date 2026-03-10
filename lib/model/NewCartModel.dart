class NewCartModel {
  int quantity;
  String productName;
  String productPrice;
  String productImage;
  String productDiscount;
  String productDiscountPercentage;

  NewCartModel({
    required this.quantity,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.productDiscount,
    required this.productDiscountPercentage,
  });

  Map<String, dynamic> toJson() => {
    "quantity": quantity,
    "productName": productName,
    "productPrice": productPrice,
    "productImage": productImage,
    "productDiscount": productDiscount,
    "productDiscountPercentage": productDiscountPercentage,
  };

  factory NewCartModel.fromJson(Map<String, dynamic> json) => NewCartModel(
    quantity: json["quantity"],
    productName: json["productName"],
    productPrice: json["productPrice"],
    productImage: json["productImage"],
    productDiscount: json["productDiscount"],
    productDiscountPercentage: json["productDiscountPercentage"],
  );
}