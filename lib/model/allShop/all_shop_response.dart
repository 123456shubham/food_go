class Product {
  num? id;
  num? finalPrice;
  String? name;
  String? slug;
  String? description;
  String? price;
  String? discountPrice;
  String? image;
  String? foodType;
  bool? isAvailable;
  num? stock;
  num? rating;
  num? totalReviews;
  bool? isFeatured;
  bool? isRecommended;
  num? preparationTime;
  num? displayOrder;
  String? createdAt;
  String? updatedAt;
  num? shop;
  num? category;

  Product({
    this.id, this.finalPrice, this.name, this.slug, this.description, this.price, this.discountPrice, this.image, this.foodType, this.isAvailable, this.stock, this.rating, this.totalReviews, this.isFeatured, this.isRecommended, this.preparationTime, this.displayOrder, this.createdAt, this.updatedAt, this.shop, this.category
  });

  Product copyWith({
    num? id, num? finalPrice, String? name, String? slug, String? description, String? price, String? discountPrice, String? image, String? foodType, bool? isAvailable, num? stock, num? rating, num? totalReviews, bool? isFeatured, bool? isRecommended, num? preparationTime, num? displayOrder, String? createdAt, String? updatedAt, num? shop, num? category
  }) =>
      Product(id: id ?? this.id,
          finalPrice: finalPrice ?? this.finalPrice,
          name: name ?? this.name,
          slug: slug ?? this.slug,
          description: description ?? this.description,
          price: price ?? this.price,
          discountPrice: discountPrice ?? this.discountPrice,
          image: image ?? this.image,
          foodType: foodType ?? this.foodType,
          isAvailable: isAvailable ?? this.isAvailable,
          stock: stock ?? this.stock,
          rating: rating ?? this.rating,
          totalReviews: totalReviews ?? this.totalReviews,
          isFeatured: isFeatured ?? this.isFeatured,
          isRecommended: isRecommended ?? this.isRecommended,
          preparationTime: preparationTime ?? this.preparationTime,
          displayOrder: displayOrder ?? this.displayOrder,
          createdAt: createdAt ?? this.createdAt,
          updatedAt: updatedAt ?? this.updatedAt,
          shop: shop ?? this.shop,
          category: category ?? this.category);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["id"] = id;
    map["final_price"] = finalPrice;
    map["name"] = name;
    map["slug"] = slug;
    map["description"] = description;
    map["price"] = price;
    map["discount_price"] = discountPrice;
    map["image"] = image;
    map["food_type"] = foodType;
    map["is_available"] = isAvailable;
    map["stock"] = stock;
    map["rating"] = rating;
    map["total_reviews"] = totalReviews;
    map["is_featured"] = isFeatured;
    map["is_recommended"] = isRecommended;
    map["preparation_time"] = preparationTime;
    map["display_order"] = displayOrder;
    map["created_at"] = createdAt;
    map["updated_at"] = updatedAt;
    map["shop"] = shop;
    map["category"] = category;
    return map;
  }

  Product.fromJson(dynamic json) {
    id = json["id"];
    finalPrice = json["final_price"];
    name = json["name"];
    slug = json["slug"];
    description = json["description"];
    price = json["price"];
    discountPrice = json["discount_price"];
    image = json["image"];
    foodType = json["food_type"];
    isAvailable = json["is_available"];
    stock = json["stock"];
    rating = json["rating"];
    totalReviews = json["total_reviews"];
    isFeatured = json["is_featured"];
    isRecommended = json["is_recommended"];
    preparationTime = json["preparation_time"];
    displayOrder = json["display_order"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    shop = json["shop"];
    category = json["category"];
  }
}

class Shop {
  num? id;
  String? logo;
  List<String>? shopImagesList;
  String? name;
  String? ownerName;
  String? phone;
  String? email;
  dynamic description;
  String? address;
  String? city;
  String? state;
  String? pincode;
  num? latitude;
  num? longitude;
  String? openingTime;
  String? closingTime;
  String? status;
  bool? isActive;
  bool? isVerified;
  String? createdAt;
  String? updatedAt;
  num? user;

  Shop({
    this.id, this.logo, this.shopImagesList, this.name, this.ownerName, this.phone, this.email, this.description, this.address, this.city, this.state, this.pincode, this.latitude, this.longitude, this.openingTime, this.closingTime, this.status, this.isActive, this.isVerified, this.createdAt, this.updatedAt, this.user
  });

  Shop copyWith({
    num? id, String? logo, List<
        String>? shopImagesList, String? name, String? ownerName, String? phone, String? email, dynamic description, String? address, String? city, String? state, String? pincode, num? latitude, num? longitude, String? openingTime, String? closingTime, String? status, bool? isActive, bool? isVerified, String? createdAt, String? updatedAt, num? user
  }) =>
      Shop(id: id ?? this.id,
          logo: logo ?? this.logo,
          shopImagesList: shopImagesList ?? this.shopImagesList,
          name: name ?? this.name,
          ownerName: ownerName ?? this.ownerName,
          phone: phone ?? this.phone,
          email: email ?? this.email,
          description: description ?? this.description,
          address: address ?? this.address,
          city: city ?? this.city,
          state: state ?? this.state,
          pincode: pincode ?? this.pincode,
          latitude: latitude ?? this.latitude,
          longitude: longitude ?? this.longitude,
          openingTime: openingTime ?? this.openingTime,
          closingTime: closingTime ?? this.closingTime,
          status: status ?? this.status,
          isActive: isActive ?? this.isActive,
          isVerified: isVerified ?? this.isVerified,
          createdAt: createdAt ?? this.createdAt,
          updatedAt: updatedAt ?? this.updatedAt,
          user: user ?? this.user);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["id"] = id;
    map["logo"] = logo;
    map["shop_images"] = shopImagesList;
    map["name"] = name;
    map["owner_name"] = ownerName;
    map["phone"] = phone;
    map["email"] = email;
    map["description"] = description;
    map["address"] = address;
    map["city"] = city;
    map["state"] = state;
    map["pincode"] = pincode;
    map["latitude"] = latitude;
    map["longitude"] = longitude;
    map["opening_time"] = openingTime;
    map["closing_time"] = closingTime;
    map["status"] = status;
    map["is_active"] = isActive;
    map["is_verified"] = isVerified;
    map["created_at"] = createdAt;
    map["updated_at"] = updatedAt;
    map["user"] = user;
    return map;
  }

  Shop.fromJson(dynamic json) {
    id = json["id"];
    logo = json["logo"];
    shopImagesList =
    json["shop_images"] != null ? json["shop_images"].cast<String>() : [];
    name = json["name"];
    ownerName = json["owner_name"];
    phone = json["phone"];
    email = json["email"];
    description = json["description"];
    address = json["address"];
    city = json["city"];
    state = json["state"];
    pincode = json["pincode"];
    latitude = json["latitude"];
    longitude = json["longitude"];
    openingTime = json["opening_time"];
    closingTime = json["closing_time"];
    status = json["status"];
    isActive = json["is_active"];
    isVerified = json["is_verified"];
    createdAt = json["created_at"];
    updatedAt = json["updated_at"];
    user = json["user"];
  }
}

class Data {
  num? id;
  List<Product>? productsList;
  Shop? shop;
  String? name;
  String? image;
  String? createdAt;

  Data({
    this.id, this.productsList, this.shop, this.name, this.image, this.createdAt
  });

  Data copyWith({
    num? id, List<
        Product>? productsList, Shop? shop, String? name, String? image, String? createdAt
  }) =>
      Data(id: id ?? this.id,
          productsList: productsList ?? this.productsList,
          shop: shop ?? this.shop,
          name: name ?? this.name,
          image: image ?? this.image,
          createdAt: createdAt ?? this.createdAt);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["id"] = id;
    if (productsList != null) {
      map["products"] = productsList?.map((v) => v.toJson()).toList();
    }
    if (shop != null) {
      map["shop"] = shop?.toJson();
    }
    map["name"] = name;
    map["image"] = image;
    map["created_at"] = createdAt;
    return map;
  }

  Data.fromJson(dynamic json) {
    id = json["id"];
    if (json["products"] != null) {
      productsList = [];
      json["products"].forEach((v) {
        productsList?.add(Product.fromJson(v));
      });
    }
    shop = json["shop"] != null ? Shop.fromJson(json["shop"]) : null;
    name = json["name"];
    image = json["image"];
    createdAt = json["created_at"];
  }
}

class AllShopResponse {
  bool? status;
  String? message;
  List<Data>? dataList;

  AllShopResponse({
    this.status, this.message, this.dataList
  });

  AllShopResponse copyWith({
    bool? status, String? message, List<Data>? dataList
  }) =>
      AllShopResponse(status: status ?? this.status,
          message: message ?? this.message,
          dataList: dataList ?? this.dataList);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
    };
    map["status"] = status;
    map["message"] = message;
    if (dataList != null) {
      map["data"] = dataList?.map((v) => v.toJson()).toList();
    }
    return map;
  }

  AllShopResponse.fromJson(dynamic json) {
    status = json["status"];
    message = json["message"];
    if (json["data"] != null) {
      dataList = [];
      json["data"].forEach((v) {
        dataList?.add(Data.fromJson(v));
      });
    }
  }
}