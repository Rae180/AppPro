part of 'complaint_form_bloc.dart';

class ComplaintFormState {}

final class ComplaintFormInitial extends ComplaintFormState {}

final class ComplaintFormLoading extends ComplaintFormState {}

final class ComplaintFormSuccess extends ComplaintFormState {
  final String referenceNumber;

  ComplaintFormSuccess({required this.referenceNumber});
}

final class ComplaintFormError extends ComplaintFormState {
  final String message;

  ComplaintFormError({required this.message});
}
