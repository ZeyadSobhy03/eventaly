import 'package:eventaly/core/extension/location_ex.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConfigProvider extends ChangeNotifier {
  ConfigProvider() {
    loadThemeFromPrefs();
    loadLanguageFromPrefs();
    loadBoardingFromPrefs();
  }
  ThemeMode currentTheme = ThemeMode.light;
  String currentLanguage = 'en';
  bool onBoarding = true;

  bool get isLightTheme => currentTheme == ThemeMode.light;
  bool get isEnglish => currentLanguage == 'en';
  Future<void> saveThemeToPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme', currentTheme.toString());
  }
  Future<void> loadThemeFromPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? themeString = prefs.getString('theme');
    if (themeString != null) {
      currentTheme = ThemeMode.values.firstWhere(
        (e) => e.toString() == themeString,
        orElse: () => ThemeMode.light,
      );
    } else {
      currentTheme = ThemeMode.light;
    }
    notifyListeners();
  }
  Future<void>saveLanguageToPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', currentLanguage);
  }
  Future<void> loadLanguageFromPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? languageString = prefs.getString('language');
    if (languageString != null) {
      currentLanguage = languageString;
    } else {
      currentLanguage = 'en';
    }
    notifyListeners();
  }
  Future<void>saveBoardingToPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onBoarding', true);
  }
  Future<void> loadBoardingFromPrefs() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    onBoarding = prefs.getBool('onBoarding') ?? false;


    notifyListeners();
  }


  void changeThemeApp(ThemeMode newTheme) {
    if (newTheme == currentTheme) return;
    currentTheme = newTheme;
    saveThemeToPrefs();
    notifyListeners();
  }

  void changeLanguageApp(String newLanguage) {
    if (newLanguage == currentLanguage) return;
    currentLanguage = newLanguage;
    saveLanguageToPrefs();
    notifyListeners();
  }

  // get location
  // permission
  // check if location is enabled
  Location location = Location();
  String message = 'check location';
  LatLng? currentLatLng;
  String? address;

  Future<void> getAddressFromLatLng() async {
    if (currentLatLng == null) {
      message = "Location not available yet";
      notifyListeners();
      return;
    }

    address = await currentLatLng!.getAddress();
    notifyListeners();
  }

  getLocation() async {
    bool isPermissionEnable = await _checkPermission();
    if (!isPermissionEnable) {
      message = 'Location permission is not granted';
      notifyListeners();
      return;
    }
    bool isServiceEnable = await _serviceEnabled();
    if (!isServiceEnable) {
      message = 'Location service is not enabled';
      notifyListeners();
      return;
    }
    LocationData getLocation = await location.getLocation();
    LocationData locationData = await location.getLocation(); ///  current location
    goToLocation(LatLng(getLocation.latitude ?? 0, getLocation.longitude ?? 0));
    currentLatLng = LatLng(locationData.latitude ?? 0, locationData.longitude ?? 0);
    notifyListeners();
  }

  CameraPosition initialCameraPosition = CameraPosition(
    target: LatLng(37.43296265331129, -122.08832357078792),
    zoom: 17,
  );
  Set<Marker> markers = {
    Marker(
      markerId: MarkerId('1'),
      position: LatLng(37.43296265331129, -122.08832357078792),
      infoWindow: InfoWindow(title: 'Eventaly', snippet: 'Eventaly Location'),
    ),
  };
  late GoogleMapController mapController;

  goToLocation(LatLng location) {
    mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: LatLng(location.latitude, location.longitude),
          zoom: 17,
        ),
      ),
    );
    markers = {
      Marker(
        markerId: MarkerId('1'),
        position: LatLng(location.latitude, location.longitude),
        infoWindow: InfoWindow(title: 'Eventaly', snippet: 'Eventaly Location'),
      ),
    };
    notifyListeners();
  }

  streamLocation() {
    location.onLocationChanged.listen((location) {
      goToLocation(LatLng(location.latitude ?? 0, location.longitude ?? 0));
    });
  }

  // get permission
  Future<bool> _checkPermission() async {
    PermissionStatus permissionStatus = await location.requestPermission();
    if (permissionStatus == PermissionStatus.denied) {
      permissionStatus = await location.hasPermission();
    }
    return permissionStatus == PermissionStatus.granted;
  }

  Future<bool> _serviceEnabled() async {
    bool isServiceEnable = await location.serviceEnabled();
    if (!isServiceEnable) {
      isServiceEnable = await location.requestService();
    }
    return isServiceEnable;
  }
}
