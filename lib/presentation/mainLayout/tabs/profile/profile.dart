import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/core/resources/routes/routes_manger.dart';
import 'package:eventaly/data/Dm/user_dm.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/assets_manger/assets_manger.dart';
import '../../../../core/widgets/custom_drop_down_widget.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../providers/config_provider.dart';

class Profile extends StatefulWidget {
  Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String selectedLanguage = 'English';
  String? selectedTheme;

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    selectedTheme = AppLocalizations.of(context)!.light;
  }

  @override
  Widget build(BuildContext context) {
    var configProvider = Provider.of<ConfigProvider>((context));
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            color: ColorMangers.blue,
            borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64.r)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 1,
                  child: Image.asset(
                    ImageAssets.routeImage,
                    height: 200.h,
                    width: 100.w,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      Text(
                        UserDm.currentUser!.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        UserDm.currentUser!.email,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        CustomDropDownWidget(
          text: AppLocalizations.of(context)!.language,
          menuList: ['English', 'عربي'],
          selectedField: configProvider.isEnglish? 'English' : 'عربي',
          onChanged: (newLanguage) {
           configProvider.changeLanguageApp(newLanguage=='English'? 'en':'ar');
          },
        ),
        const SizedBox(height: 16),
        CustomDropDownWidget(
          text: AppLocalizations.of(context)!.theme,
          menuList: [
            AppLocalizations.of(context)!.light,
            AppLocalizations.of(context)!.dark,
          ],
          selectedField:
              configProvider.isLightTheme
                  ? AppLocalizations.of(context)!.light
                  : AppLocalizations.of(context)!.dark,
          onChanged: (newTheme) {
            configProvider.changeThemeApp(
              newTheme == AppLocalizations.of(context)!.light
                  ? ThemeMode.light
                  : ThemeMode.dark,
            );
          },
        ),
        const SizedBox(height: 32),
        CustomElevatedButton(
          text: AppLocalizations.of(context)!.logout,
          onPress: _logout,
        ),
      ],
    );
  }

  void _logout() {
    FirebaseServices.logout();
    Navigator.pushReplacementNamed(context, RouteMangers.signIn);


  }
}
