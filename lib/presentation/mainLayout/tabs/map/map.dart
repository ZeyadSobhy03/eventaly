import 'package:eventaly/data/Dm/category_dm.dart';
import 'package:eventaly/presentation/mainLayout/tabs/map/widgets/map_item_widget.dart';
import 'package:eventaly/providers/config_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_event.dart';
import '../../../../data/Dm/event_Dm.dart';
import '../../../../data/Dm/user_dm.dart';
import '../../../../data/firebase_services/firebase_services.dart';

class MapTab extends StatefulWidget {
  const MapTab({super.key});

  @override
  State<MapTab> createState() => _MapTabState();
}

class _MapTabState extends State<MapTab> {
  late ConfigProvider configProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    configProvider = Provider.of<ConfigProvider>(context, listen: false);
    configProvider.getLocation();
  }

  @override
  Widget build(BuildContext context) {
    configProvider = Provider.of<ConfigProvider>(context);
    return Consumer<ConfigProvider>(
      builder: (context, configProvider, child) {
        return Stack(
          children: [
            GoogleMap(
              onMapCreated: (controller) {
                configProvider.mapController = controller;
              },
              markers: configProvider.markers,
              initialCameraPosition: configProvider.initialCameraPosition,
            ),
            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: SizedBox(
                height: 130.h,
                child: StreamBuilder(
                  stream: FirebaseServices.getEventRealTimeUpdate(
                    CategoryDM(
                      id: '1',
                      categoryName: 'ALl',
                      imagePath: "imagePath",
                      iconPath: "uh",
                      imageDark: "imageDark",
                    ),
                  ),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      Text('error');
                    }
                    List<EventDm> events = snapshot.data ?? [];
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemBuilder:
                          (context, index) => SizedBox(
                            width: 350.w,
                            child: MapItemWidget(
                                                    event: events[index],
                            ),
                          ),
                      itemCount: events.length,
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
