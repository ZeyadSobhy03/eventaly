import 'package:eventaly/presentation/authoutaction/forgetPassword/forget_password.dart';
import 'package:eventaly/presentation/create_event/detail_event.dart';
import 'package:eventaly/presentation/mainLayout/tabs/fav/fav.dart';
import 'package:eventaly/presentation/onboarding_screen/pages_onbording.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../../data/Dm/event_Dm.dart';
import '../../../presentation/authoutaction/signIn/sign_in.dart';
import '../../../presentation/authoutaction/signUp/sign_up.dart';
import '../../../presentation/create_event/create_event.dart';
import '../../../presentation/create_event/edit_event.dart';
import '../../../presentation/create_event/selected_location.dart';
import '../../../presentation/mainLayout/main_layout.dart';
import '../../../presentation/onboarding_screen/FirstOnboarding_screen.dart';


class RouteMangers {
  static const String signUp = '/signUp';
  static const String signIn = '/signIn';
  static const String forgetPassword = '/home';
  static const String mainLayout = '/mainLayout';
  static const String createEvent = '/createEvent';
  static const String onBoardingPage = '/onBoardingPage';
  static const String favourites = '/favourites';
  static const String selectedLocation = '/selectedLocation';
  static const String pagesOnbording = '/pagesOnbording';
  static const String detailScreen = '/detailScreen';
  static const String editEvent = '/editEvent';

  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case (signIn):
        return CupertinoPageRoute(builder: (_) => const SignIn());
      case (signUp):
        return CupertinoPageRoute(builder: (_) => const SignUp());
      case (mainLayout):
        return CupertinoPageRoute(builder: (_) => const MainLayout());
      case (createEvent):
        return CupertinoPageRoute(
            settings: settings,
            builder: (_) => CreateEvent(
              eventDm: settings.arguments as EventDm?,
            ));
        case (forgetPassword):
        return CupertinoPageRoute(builder: (_) => const ForgetPassword());
      case (onBoardingPage):
        return CupertinoPageRoute(builder: (_) => FristOnboardingScreenPage());
      case (favourites):
        return CupertinoPageRoute(builder: (_) => Fav());
      case (selectedLocation):
        return CupertinoPageRoute(builder: (_) => SelectedLocation());
      case (pagesOnbording):
        return CupertinoPageRoute(builder: (_) => PagesOnbording());
      case (detailScreen):
        final args = settings.arguments;
        if (args is EventDm) {
          return CupertinoPageRoute(
            builder: (_) => DetailEvent(eventDm: args),
          );
        } else {
          return CupertinoPageRoute(
            builder: (_) => const Scaffold(
              body: Center(child: Text("Invalid arguments for DetailEvent")),
            ),
          );
        }
        case (editEvent):
          return CupertinoPageRoute(
            builder: (_) => EditEvent(eventDm: settings.arguments as EventDm),
          );
    }
    return null;
  }
}
