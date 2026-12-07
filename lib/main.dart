import 'package:eventaly/eventaly_app.dart';
import 'package:eventaly/presentation/create_event/provider/selected_location_provider.dart';
import 'package:eventaly/providers/config_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main()async {

  WidgetsFlutterBinding.ensureInitialized();
  ConfigProvider configProvider = ConfigProvider();
  await configProvider.loadBoardingFromPrefs();
  await configProvider.loadBoardingFromPrefs();
  await configProvider.loadThemeFromPrefs();
  await configProvider.loadLanguageFromPrefs();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ConfigProvider()),
        ChangeNotifierProvider(create: (_) => SelectedLocationProvider()),
      ],
      // ignore: prefer_const_constructors

      child: const EventalyApp()));
}
