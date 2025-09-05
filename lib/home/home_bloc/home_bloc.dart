import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc_practice/data/cart_data.dart';
import 'package:flutter_bloc_practice/data/grocery_data.dart';
import 'package:flutter_bloc_practice/data/wishlist_data.dart';
import 'package:flutter_bloc_practice/home/data_model/product_data_model.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>(homeInitialEvent);
    on<HomeNavigateWishlistEvent>(homeNavigateWishlistEvent);
    on<HomeNavigateCartEvent>(homeNavigateCartEvent);
    on<HomeClickedWishlistButtonEvent>(homeClickedWishlistButtonEvent);
    on<HomeClickedCartButtonEvent>(homeClickedCartButtonEvent);
  }

  FutureOr<void> homeInitialEvent(
    HomeInitialEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 3));
    emit(
      HomeLoadedSuccessState(
        products: Grocery.groceryProducts
            .map(
              (e) => ProductDataModel(
                id: e['id'],
                name: e['name'],
                description: e['description'],
                price: e['price'],
                imageUrl: e['imageUrl'],
              ),
            )
            .toList(),
      ),
    );
  }

  FutureOr<void> homeNavigateWishlistEvent(
    HomeNavigateWishlistEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(HomeNavigateWishlistState());
  }

  FutureOr<void> homeNavigateCartEvent(
    HomeNavigateCartEvent event,
    Emitter<HomeState> emit,
  ) {
    emit(HomeNavigateCartState());
  }

  FutureOr<void> homeClickedWishlistButtonEvent(
    HomeClickedWishlistButtonEvent event,
    Emitter<HomeState> emit,
  ) {
    wishlistProducts.add(event.clickedProduct);
    emit(HomeWishlistButtonClickedState());
  }

  FutureOr<void> homeClickedCartButtonEvent(
    HomeClickedCartButtonEvent event,
    Emitter<HomeState> emit,
  ) {
    cartProducts.add(event.clickedProduct);
    emit(HomeCartButtonClickedState());
  }
}
