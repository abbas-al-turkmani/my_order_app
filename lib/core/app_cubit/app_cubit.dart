import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:my_order/features/create_order/data/datasources/abstruct/product_datasource.dart';
import 'package:my_order/features/create_order/data/models/order_item_model.dart';
import 'package:my_order/features/home/data/models/product_model.dart';

import '../../features/create_order/data/models/order_type.dart';
import 'app_state.dart';

class AppCubit extends Cubit<AppState> {
  AppCubit(this.productDatasource) : super(AppState.initState());

  String get userPhoneNumber => state.userPhoneNumber;
  void setUserPhoneNumber(String userPhoneNumber) =>
      emit(state.copyWith(userPhoneNumber: userPhoneNumber));

  void setTheme(ThemeMode newTheme) => emit(state.copyWith(appTheme: newTheme));

  final ProductDatasource productDatasource;

  void addToCart(ProductModel model) {
    List<OrderItemModel> newList = List.from(state.cart);

    final existingItemIndex = newList.indexWhere(
      (i) => i.product.id == model.id,
    );

    if (existingItemIndex > -1) {
      newList[existingItemIndex].copyWith(
        amount: newList[existingItemIndex].amount + 1,
        finalPrice:
            (newList[existingItemIndex].amount + 1) * model.price.toDouble(),
      );
    } else {
      newList.add(
        OrderItemModel(
          id: state.cart.length,
          product: model,
          amount: 1,
          finalPrice: model.price.toDouble(),
          orderDetailes: '',
        ),
      );
    }

    emit(state.copyWith(cart: newList));
  }

  Future<void> getProducts(OrderType type) async {
    emit(state.copyWith(products: List.empty(), isProdutsLoading: true));

    emit(
      (await productDatasource.getProducts(type)).fold(
        (l) => state.copyWith(products: List.empty(), isProdutsLoading: false),
        (r) => state.copyWith(products: List.from(r), isProdutsLoading: false),
      ),
    );
  }
}
