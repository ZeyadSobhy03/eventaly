// detail_event.dart
import 'package:eventaly/core/extension/date_extension.dart';
import 'package:eventaly/core/extension/location_ex.dart';
import 'package:eventaly/core/resources/routes/routes_manger.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:eventaly/data/Dm/user_dm.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:eventaly/presentation/create_event/provider/widgets/location_address_widget.dart';
import 'package:eventaly/providers/config_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/resources/color_manger/color_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';



class DetailEvent extends StatefulWidget {
  final EventDm eventDm;

  const DetailEvent({super.key, required this.eventDm});

  @override
  State<DetailEvent> createState() => _DetailEventState();
}

class _DetailEventState extends State<DetailEvent> {



  @override


  // void _loadAddress() async {
  //   address = await latLng.getAddress();
  //   setState(() {}); // نعمل تحديث للواجهة لما العنوان يوصل
  // }

  @override
  Widget build(BuildContext context) {
    ConfigProvider configProvider = Provider.of<ConfigProvider>(context);
    bool isDarkMode = configProvider.currentTheme == ThemeMode.dark;

    print('LAT: ${widget.eventDm.lat}, LNG: ${widget.eventDm.lng}');

    void deleteEvent() {
      FirebaseServices.removeEventFromFireBase(widget.eventDm.id);
      Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(
        title:  Text(AppLocalizations.of(context)!.event_details),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: widget.eventDm.userId==UserDm.currentUser!.id ? [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.pushNamed(
                context,
                RouteMangers.createEvent,
                arguments: widget.eventDm,
              );
            },
          ),
          IconButton(icon: const Icon(Icons.delete), onPressed: deleteEvent),
        ] :[],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              isDarkMode? Image.asset(
                widget.eventDm.category.imageDark,
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
              ):Image.asset(
                widget.eventDm.category.imagePath,
                width: double.infinity,
                height: 200.h,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 8.h),
              Text(
                widget.eventDm.title,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(height: 8.h),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  side: BorderSide(color: ColorMangers.blue, width: 1.w),
                ),
                leading: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.r),
                    color: Theme.of(context).primaryColor,
                  ),
                  child: Icon(color: ColorMangers.white, Icons.calendar_month),
                ),
                title: Text(
                  widget.eventDm.dateTime.toFormatDate,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                subtitle: Text(
                  widget.eventDm.dateTime.toFormatDateWithTime,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              SizedBox(height: 8.h),
              LocationAddressWidget(address: widget.eventDm.address,),

              SizedBox(height: 8.h),
              SizedBox(
                width: double.infinity,
                height: 200.h,
                child: GoogleMap(
                  rotateGesturesEnabled: false,
                  zoomControlsEnabled: false,
                  scrollGesturesEnabled: false,
                  tiltGesturesEnabled: false,

                  initialCameraPosition: CameraPosition(
                    target: LatLng(
                      widget.eventDm.lat ?? 0.0,
                      widget.eventDm.lng ?? 0.0,
                    ),
                    zoom: 14,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('eventLocation'),
                      position: LatLng(
                        widget.eventDm.lat ?? 0,
                        widget.eventDm.lng ?? 0,
                      ),
                      infoWindow: InfoWindow(title: widget.eventDm.title),
                    ),
                  },
                ),
              ),
              SizedBox(height: 8.h),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Description',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    widget.eventDm.description,
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
