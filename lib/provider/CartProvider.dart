import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/NewCartModel.dart';

class CartProvider with ChangeNotifier {

  List<NewCartModel> _cartItems = [];

  List<NewCartModel> get cartItems => _cartItems;

  /// TOTAL ITEMS COUNT
  int get cartCount => _cartItems.length;

  /// ADD PRODUCT TO CART
  void addItem(NewCartModel item){
    int index = _cartItems.indexWhere(
            (element) => element.productName == item.productName);

    if(index != -1){
      _cartItems[index].quantity++;
    }else{
      _cartItems.add(item);
    }

    saveCart(); // save after change
    notifyListeners();
  }

  /// REMOVE PRODUCT
  void removeItem(int index){
    _cartItems.removeAt(index);
    saveCart();
    notifyListeners();
  }

  /// INCREMENT QUANTITY (Cart Screen)
  void incrementQuantity(int index){
    _cartItems[index].quantity++;
    saveCart();
    notifyListeners();
  }

  /// DECREMENT QUANTITY (Cart Screen)
  void decrementQuantity(int index){
    if(_cartItems[index].quantity > 1){
      _cartItems[index].quantity--;
    }else{
      _cartItems.removeAt(index);
    }
    saveCart();
    notifyListeners();
  }

  /// ------------------------------
  /// HOME PAGE GRID METHODS
  /// ------------------------------

  /// GET PRODUCT QUANTITY USING NAME
  int getQuantity(String productName){
    try{
      return _cartItems
          .firstWhere((item) => item.productName == productName)
          .quantity;
    }catch(e){
      return 0;
    }
  }

  /// INCREMENT USING PRODUCT NAME
  void increment(String productName){
    int index = _cartItems.indexWhere(
            (element) => element.productName == productName);

    if(index != -1){
      _cartItems[index].quantity++;
      saveCart();
      notifyListeners();
    }
  }

  /// DECREMENT USING PRODUCT NAME
  void decrement(String productName){
    int index = _cartItems.indexWhere(
            (element) => element.productName == productName);

    if(index != -1){
      if(_cartItems[index].quantity > 1){
        _cartItems[index].quantity--;
      }else{
        _cartItems.removeAt(index);
      }
      saveCart();
      notifyListeners();
    }
  }

  /// TOTAL PRICE
  double get totalPrice {
    double total = 0;
    for (var item in _cartItems) {
      total += double.parse(item.productDiscount) * item.quantity;
    }
    return total;
  }

  /// ------------------------------
  /// PERSISTENT STORAGE USING SHARED PREFERENCES
  /// ------------------------------

  /// SAVE CART
  Future<void> saveCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> cartJson = _cartItems.map((item) => jsonEncode(item.toJson())).toList();
    prefs.setStringList("cart", cartJson);
  }

  /// LOAD CART
  Future<void> loadCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? cartJson = prefs.getStringList("cart");
    if(cartJson != null){
      _cartItems = cartJson.map((e) => NewCartModel.fromJson(jsonDecode(e))).toList();
      notifyListeners();
    }
  }

}