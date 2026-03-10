class ProductModel {
  String image="";
  String name="";
  String price="";
  String discountPrice="";
  String category="";   // 👈 Add this
  String description="";

  ProductModel({required this.image,required this.name,required this.price,required this.discountPrice,required this.category, required this.description});


}