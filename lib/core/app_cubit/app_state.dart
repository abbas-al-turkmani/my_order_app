import 'package:flutter/material.dart';

import 'package:my_order/features/create_order/data/models/order_item_model.dart';

import '../../features/home/data/models/product_model.dart';

class AppState {
  final String userPhoneNumber;
  final ThemeMode appTheme;
  final List<ProductModel> products;
  final bool isProdutsLoading;

  final List<OrderItemModel> cart;

  AppState({
    required this.userPhoneNumber,
    required this.appTheme,
    required this.products,
    required this.isProdutsLoading,
    required this.cart,
  });

  factory AppState.initState() => AppState(
    userPhoneNumber: '',
    appTheme: ThemeMode.system,
    products: List.empty(),
    isProdutsLoading: false,
    cart: List.empty(),
  );

  AppState copyWith({
    String? userPhoneNumber,
    ThemeMode? appTheme,
    List<ProductModel>? products,
    bool? isProdutsLoading,
    List<OrderItemModel>? cart,
  }) {
    return AppState(
      userPhoneNumber: userPhoneNumber ?? this.userPhoneNumber,
      appTheme: appTheme ?? this.appTheme,
      products: products ?? this.products,
      isProdutsLoading: isProdutsLoading ?? this.isProdutsLoading,
      cart: cart ?? this.cart,
    );
  }
}
