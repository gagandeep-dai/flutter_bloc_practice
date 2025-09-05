import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc_practice/data/wishlist_data.dart';
import 'package:flutter_bloc_practice/home/data_model/product_data_model.dart';

part 'wishlist_event.dart';

part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistInitial()) {
    on<WishlistInitialEvent>(wishlistInitialEvent);
    on<WishlistRemoveFromWishlistEvent>(wishlistRemoveFromWishlistEvent);
  }

  FutureOr<void> wishlistInitialEvent(
    WishlistInitialEvent event,
    Emitter<WishlistState> emit,
  ) {
    emit(WishListSuccessState(wishlistItems: wishlistProducts));
  }

  FutureOr<void> wishlistRemoveFromWishlistEvent(
    WishlistRemoveFromWishlistEvent event,
    Emitter<WishlistState> emit,
  ) {
    wishlistProducts.remove(event.productDataModel);
    emit(WishListSuccessState(wishlistItems: wishlistProducts));
  }
}
