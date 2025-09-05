part of 'home_bloc.dart';

@immutable
abstract class HomeEvent {}

class HomeInitialEvent extends HomeEvent {}

class HomeNavigateCartEvent extends HomeEvent {}

class HomeNavigateWishlistEvent extends HomeEvent {}

class HomeClickedCartButtonEvent extends HomeEvent {
  final ProductDataModel clickedProduct;

  HomeClickedCartButtonEvent({required this.clickedProduct});
}

class HomeClickedWishlistButtonEvent extends HomeEvent {
  final ProductDataModel clickedProduct;

  HomeClickedWishlistButtonEvent({required this.clickedProduct});

}
