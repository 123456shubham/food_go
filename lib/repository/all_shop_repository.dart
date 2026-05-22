import 'package:learn/model/allShop/all_shop_response.dart';

import '../service/ApiService.dart';

class AllShopRepository {
  final ApiService apiService =
  ApiService();

  Future<AllShopResponse> allShopList(
      ) async {

    final response =
    await apiService.getAllShopCategory();

    return AllShopResponse.fromJson(response.data);
  }
}