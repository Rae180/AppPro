import 'dart:convert';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:start/core/api_service/base_Api_service.dart';
import 'package:start/core/api_service/base_repo.dart';
import 'package:start/core/constants/api_consts.dart';
import 'package:start/core/errors/failures.dart';

part 'complaint_form_event.dart';
part 'complaint_form_state.dart';

class ComplaintFormBloc extends Bloc<ComplaintFormEvent, ComplaintFormState> {
  final BaseApiService client;
  ComplaintFormBloc({required this.client}) : super(ComplaintFormInitial()) {
    on<SubmitComplaintEvent>((event, emit)  async {
       emit(ComplaintFormLoading());

      final response = await BaseRepo.repoRequest(request: () async {
        return await client.multipart2(
          url: ApiConstants.submitCom,
          jsonBody: {
            "complaint_type_code": event.complaintTypeCode,
            "department": event.department,
            "description": event.description,
            "location_address": event.locationAddress,
            "latitude": event.latitude,
            "longitude": event.longitude,
          },
          attributeName: "attachments", // backend expects this key
          files: event.attachments,     // optional List<File>  
        );
      });

      await response.fold(
        (f) async {
          switch (f.runtimeType) {
            case OfflineFailure:
              emit(ComplaintFormError(message: 'No internet connection'));
              break;
            case NetworkErrorFailure:
              emit(ComplaintFormError(message: (f as NetworkErrorFailure).message));
              break;
            default:
              emit(ComplaintFormError(message: 'Error submitting complaint'));
          }
        },
        (responseData) async {
          final data = responseData as Map<String, dynamic>;
          emit(ComplaintFormSuccess(
            
            referenceNumber: data['reference_number'],
          ));
        },
      );
    });
  }
    }
