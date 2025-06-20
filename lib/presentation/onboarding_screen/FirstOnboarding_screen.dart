import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:day_night_themed_switcher/day_night_themed_switcher.dart';
import 'package:eventaly/core/resources/assets_manger/assets_manger.dart';
import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/core/resources/routes/routes_manger.dart';
import 'package:eventaly/presentation/onboarding_screen/onboardingPageModel.dart';
import 'package:eventaly/presentation/onboarding_screen/onboardingScreen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../providers/config_provider.dart';

class FristOnboardingScreenPage extends StatefulWidget {
  const FristOnboardingScreenPage({super.key});

  @override
  State<FristOnboardingScreenPage> createState() => _FristOnboardingScreenPageState();
}

class _FristOnboardingScreenPageState extends State<FristOnboardingScreenPage> {

  @override
  Widget build(BuildContext context) {
    var configProvider = Provider.of<ConfigProvider>((context));
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(

          children: [
            Image.asset(
              ImageAssets.upperLogo,
              width: 120,
              height: MediaQuery.of(context).size.height * 0.2,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  ImageAssets.beginCreative,
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: MediaQuery.of(context).size.height * 0.3,
                ),
                const SizedBox(height: 20),
                Text(
                  AppLocalizations.of(context)!.personalize_experience,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context)!.choose_theme_and_language,
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Text(AppLocalizations.of(context)!.choose_theme,),
                    Spacer(),
                    DayNightSwitch(
                      initiallyDark: configProvider.currentTheme == ThemeMode.dark,
                      onChange: (isDark) {
                        if(isDark) {
                          configProvider.changeThemeApp(ThemeMode.dark);
                        } else {
                          configProvider.changeThemeApp(ThemeMode.light);
                        }


                      },

                    )

                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Text(AppLocalizations.of(context)!.choose_language),
                    Spacer(),
                    Localizations.override(context: context,
                      child: AnimatedToggleSwitch<String>.rolling(
                        animationCurve: Curves.easeInOut,
                        style: ToggleStyle(
                          backgroundColor: Colors.transparent,
                          borderColor: ColorMangers.blue,
                          indicatorColor: ColorMangers.blue,
                        ),
                        current: configProvider.currentLanguage,
                        values: const ['en', 'ar'],
                        iconOpacity: 0.6,
                        borderWidth: 1.0,
                        height: 40,
                        iconList: [
                          Image.asset(ImageAssets.en),
                          Image.asset(ImageAssets.ar),
                        ],
                        onChanged: (value) {
                          configProvider.changeLanguageApp(value);
                        },


                      ),
                    )


                  ],
                ),
                SizedBox(height: 40,),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, RouteMangers.pagesOnbording);
                  },
                  child:  Text(AppLocalizations.of(context)!.get_started),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
