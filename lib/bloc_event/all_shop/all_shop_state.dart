import '../../model/allShop/all_shop_response.dart';

abstract class AllShopState {

}

class AllShopInitialState extends AllShopState{

}

class AllShopLoadingState extends AllShopState{

}

class AllShopSuccessState extends AllShopState{
  final AllShopResponse allShopResponse;
  AllShopSuccessState(this.allShopResponse);
}

class AllShopErrorState extends AllShopState{
  final String error;
  AllShopErrorState(this.error);
}