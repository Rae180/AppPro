part of 'home_page_bloc.dart';

sealed class HomePageState {}

final class HomePageInitial extends HomePageState {}

final class HomePageLoading extends HomePageState {}

class HomePageSuccess extends HomePageState {
  final List<ComplaintTypes1> complaintTypes;
  HomePageSuccess({required this.complaintTypes});
}

final class HomePageError extends HomePageState {
  final String message;

  HomePageError({required this.message});
}
