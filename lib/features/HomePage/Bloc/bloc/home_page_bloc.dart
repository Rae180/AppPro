import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:start/core/api_service/base_Api_service.dart';
import 'package:start/core/api_service/base_repo.dart';
import 'package:start/core/constants/api_consts.dart';
import 'package:start/core/errors/failures.dart';
import 'package:start/features/HomePage/Models/ComplaintTypes.dart';

part 'home_page_event.dart';
part 'home_page_state.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  final BaseApiService client;
  HomePageBloc({required this.client}) : super(HomePageInitial()) {
    on<GetComplaintTypesEvent>((event, emit) async {
      emit(HomePageLoading());

      final response = await BaseRepo.repoRequest(request: () async {
        return await client.getRequestAuth(url: ApiConstants.comtypes);
      });

      await response.fold(
        (f) async {
          switch (f.runtimeType) {
            case OfflineFailure:
              emit(HomePageError(message: 'No internet connection'));
              break;
            case NetworkErrorFailure:
              emit(HomePageError(message: (f as NetworkErrorFailure).message));
              break;
            default:
              emit(HomePageError(message: 'Error loading complaint types'));
          }
        },
        (responseData) async {
          // decode JSON string into Map
          final data = jsonDecode(responseData.body) as Map<String, dynamic>;

          // parse into your ComplaintTypes model
          final complaintTypes = ComplaintTypes.fromJson(data);

          emit(HomePageSuccess(complaintTypes: complaintTypes.complaintTypes ?? []));
        },
      );
    });
  }
}
