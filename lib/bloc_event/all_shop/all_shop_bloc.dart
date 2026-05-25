import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:learn/bloc_event/all_shop/all_shop_event.dart';
import 'package:learn/bloc_event/all_shop/all_shop_state.dart';

import 'package:learn/repository/all_shop_repository.dart';

class AllShopBloc
    extends Bloc<AllShopEvent, AllShopState> {

  final AllShopRepository repository =
  AllShopRepository();

  AllShopBloc()
      : super(AllShopInitialState()) {

    /// ===========================================================
    /// FETCH ALL SHOP EVENT
    /// ===========================================================

    on<AllShopEvent>(

          (event, emit) async {

        try {

          /// LOADING
          emit(AllShopLoadingState());

          /// API CALL
          final response =
          await repository.allShopList();

          /// SUCCESS
          if (response.status == true) {

            emit(
              AllShopSuccessState(response),
            );

          } else {

            emit(
              AllShopErrorState(

                response.message ??
                    "Something went wrong",
              ),
            );
          }

        } catch (e) {

          /// ERROR
          emit(
            AllShopErrorState(
              e.toString(),
            ),
          );
        }
      },
    );
  }
}