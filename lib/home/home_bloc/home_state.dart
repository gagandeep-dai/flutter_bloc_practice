part of 'home_bloc.dart';

@immutable
abstract class HomeState {}

abstract class HomeActionState extends HomeState {}

class HomeInitial extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadedSuccessState extends HomeState {
  final List<ProductDataModel> products;

  HomeLoadedSuccessState({required this.products});
}

class HomeErrorState extends HomeState {}

class HomeNavigateCartState extends HomeActionState {}

class HomeNavigateWishlistState extends HomeActionState {}

class HomeCartButtonClickedState extends HomeActionState {}

class HomeWishlistButtonClickedState extends HomeActionState {}
