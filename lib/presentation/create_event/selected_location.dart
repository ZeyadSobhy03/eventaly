import 'package:eventaly/presentation/create_event/provider/selected_location_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

class SelectedLocation extends StatelessWidget {
  const SelectedLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SelectedLocationProvider(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Select Location')),
        body: Consumer<SelectedLocationProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                Expanded(
                  child: GoogleMap(
                    onTap: (LatLng location) async {
                      await provider.changeSelectLocation(location);
                    },
                    onMapCreated: (controller) {
                      provider.mapController = controller;
                    },
                    markers: provider.markers,
                    initialCameraPosition: provider.initialCameraPosition,
                    myLocationButtonEnabled: true,
                    myLocationEnabled: true,

                  ),
                ),
                InkWell(
                  onTap: () {
                    if (provider.selectedLocation != null) {
                      Navigator.pop(context, provider.selectedLocation);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please select a location'),
                        ),
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    color: Theme.of(context).primaryColor,
                    child: Center(
                      child: Text(
                        provider.selectedLocation == null
                            ? 'Tap on Location To Select'
                            : 'Confirm Selected Location  ${provider.selectedLocation!.latitude.toStringAsFixed(4)}, ${provider.selectedLocation!.longitude.toStringAsFixed(4)}',
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
