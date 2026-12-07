import 'package:material_ui/material_ui.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SelectedLocationProvider extends ChangeNotifier{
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
  LatLng? selectedLocation ;
  changeSelectLocation(LatLng location) async{
    selectedLocation=location;
    markers = {
      Marker(
        markerId: MarkerId('selected'),
        position: location,
        infoWindow: InfoWindow(title: 'Selected Location', snippet: 'You selected this location'),
      ),
    };
    goToLocation(location);
    notifyListeners();
  }


}