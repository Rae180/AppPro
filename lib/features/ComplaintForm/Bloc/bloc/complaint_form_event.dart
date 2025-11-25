part of 'complaint_form_bloc.dart';

class ComplaintFormEvent {}

class SubmitComplaintEvent extends ComplaintFormEvent {
  final String complaintTypeCode;
  final String description;
  final String? department;
  final String? locationAddress;
  final double? latitude;
  final double? longitude;
   final List<File>? attachments; // optional

  SubmitComplaintEvent({
    required this.complaintTypeCode,
    required this.description,
    this.department,
    this.locationAddress,
    this.latitude,
    this.longitude,
     this.attachments,
  });
}