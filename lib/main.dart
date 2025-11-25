import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:start/config/routes/app_router.dart';
import 'package:start/core/api_service/network_api_service_http.dart';
import 'package:start/core/locator/service_locator.dart';
import 'package:start/core/utils/services/shared_preferences.dart';
import 'package:start/features/Auth/Bloc/bloc/auth_bloc.dart';
import 'package:start/features/ComplaintForm/Bloc/bloc/complaint_form_bloc.dart';
import 'package:start/features/HomePage/Bloc/bloc/home_page_bloc.dart';
import 'package:start/features/HomePage/view/Screens/HomePage.dart';
import 'package:start/features/MyCompliants/Bloc/bloc/my_complaints_bloc.dart';
import 'package:start/features/app/my_app.dart';
import 'package:start/features/theme/bloc/theme_bloc.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PreferenceUtils.init();
  await setupLocator();
  // final localizeApp = LocalizeAppImpl();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ThemeBloc(),
        ),
        BlocProvider(
          create: (context) => AuthBloc(client: NetworkApiServiceHttp()),
        ),
        BlocProvider(
          create: (context) => HomePageBloc(client: NetworkApiServiceHttp()),
        ),
        BlocProvider(
          create: (context) =>
              ComplaintFormBloc(client: NetworkApiServiceHttp()),
        ),
        BlocProvider(
          create: (context) =>
              MyComplaintsBloc(client: NetworkApiServiceHttp()),
        ),
      ],
      child: MainApp(
        appRouter: AppRouter(),
      ),
    ),
  );
}
