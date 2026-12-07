import 'package:eventaly/core/resources/routes/routes_manger.dart';
import 'package:eventaly/presentation/onboarding_screen/onboardingPageModel.dart';
import 'package:eventaly/presentation/onboarding_screen/onboardingScreen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:eventaly/l10n/app_localizations.dart';
import '../../core/resources/assets_manger/assets_manger.dart';

class PagesOnbording extends StatelessWidget {
  const PagesOnbording({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingScreen(
        onDone: () {
          Navigator.pushNamed(context, RouteMangers.signUp);
        },
        pages: [
          OnboardingPageModel(
            title: AppLocalizations.of(context)!.onboard_title_1,
            description:AppLocalizations.of(context)!.onboard_desc_1 ,

            bodyImage: ImageAssets.hotTrending,
          ),
          OnboardingPageModel(
            title: AppLocalizations.of(context)!.onboard_title_2,
            description: AppLocalizations.of(context)!.onboard_desc_2,

            bodyImage: ImageAssets.mangerDesk,
          ),
          OnboardingPageModel(
            title: AppLocalizations.of(context)!.onboard_title_3,
            description: AppLocalizations.of(context)!.onboard_desc_3,
            bodyImage: ImageAssets.socialMedia,
          ),
        ],
      ),
    );
  }
}
