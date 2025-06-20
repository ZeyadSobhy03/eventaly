import 'dart:ui';

import 'package:eventaly/config/theme/theme_manger.dart';
import 'package:eventaly/providers/config_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'core/resources/routes/routes_manger.dart';

class EventalyApp extends StatelessWidget {
  const EventalyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var configProvider = Provider.of<ConfigProvider>(context);
    return ScreenUtilInit(
      designSize: Size(
        MediaQuery.of(context).size.width,
        MediaQuery.of(context).size.height,
      ),
      minTextAdapt: true,
      splitScreenMode: true,

      builder:
          (context, child) => MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: ThemeManger.light,
            darkTheme: ThemeManger.dark,
            themeMode: configProvider.currentTheme,
            onGenerateRoute: RouteMangers.router,
            initialRoute: configProvider.onBoarding? RouteMangers.onBoardingPage :RouteMangers.signIn,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: const [
              Locale('en'),
              Locale('ar'),
            ],
            locale: Locale(configProvider.currentLanguage),
          ),
    );
  }
}
