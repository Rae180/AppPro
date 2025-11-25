part of 'my_complaints_bloc.dart';

class MyComplaintsState {}

final class MyComplaintsInitial extends MyComplaintsState {}

final class MyComplaintsLoading extends MyComplaintsState {}

class MyComplaintsSuccess extends MyComplaintsState {
  final List<Data> complaints;
  MyComplaintsSuccess({required this.complaints});
}

final class MyComplaintsError extends MyComplaintsState {
  final String message;

  MyComplaintsError({required this.message});
}
