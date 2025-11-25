import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:start/core/api_service/base_Api_service.dart';
import 'package:start/core/api_service/base_repo.dart';
import 'package:start/core/constants/api_consts.dart';
import 'package:start/features/MyCompliants/Models/MyComplaints.dart';

part 'my_complaints_event.dart';
part 'my_complaints_state.dart';

class MyComplaintsBloc extends Bloc<MyComplaintsEvent, MyComplaintsState> {
  final BaseApiService client;

  MyComplaintsBloc({required this.client}) : super(MyComplaintsInitial()) {
    on<GetMyComplaintsEvent>((event, emit) async {
      emit(MyComplaintsLoading());

      final response = await BaseRepo.repoRequest(request: () async {
        return await client.getRequestAuth(url: ApiConstants.mycomps);
      });

      await response.fold(
        (f) async {
          emit(MyComplaintsError(message: 'Failed to load complaints'));
        },
        (responseData) async {
          try {
            // responseData is an http.Response, so decode its body
            final data = jsonDecode(responseData.body) as Map<String, dynamic>;

            // Parse into your model
            final myComplaints = MyComplaints.fromJson(data);

            emit(MyComplaintsSuccess(
              complaints: myComplaints.data ?? [],
            ));
          } catch (e) {
            emit(MyComplaintsError(message: 'Parsing error: $e'));
          }
        },
      );
    });
  }
}
