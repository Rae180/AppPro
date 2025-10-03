import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:start/config/routes/app_router.dart';
import 'package:start/features/Home/view/HomePage.dart';
import 'package:start/features/localization/cubit/lacalization_cubit.dart';
import 'package:start/features/localization/localize_app_impl.dart';
import 'package:start/main.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:start/core/managers/theme_manager.dart';
// Remove ThemeBloc import

class MainApp extends StatelessWidget {
  final AppRouter appRouter;
  const MainApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) =>
                LacalizationCubit(LocalizeAppImpl())..getSavedLanguage()),
      ],
      child: BlocBuilder<LacalizationCubit, LacalizationState>(
        builder: (context, langState) {
          return MaterialApp(
            home: const HomePage(),
            title: 'APP',
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: langState.locale,
            theme: lightTheme, // Use the light theme
            darkTheme: darkTheme, // Use the dark theme
            themeMode: ThemeMode.dark, // Let the system decide or use user preference
            onGenerateRoute: appRouter.onGenerateRoute,
          );
        },
      ),
    );
  }
}
