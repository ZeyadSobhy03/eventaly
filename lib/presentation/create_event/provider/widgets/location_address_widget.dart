import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/color_manger/color_manger.dart';

class LocationAddressWidget extends StatefulWidget {
  const LocationAddressWidget({super.key, required this.address});

  final String address;

  @override
  State<LocationAddressWidget> createState() => _LocationAddressWidgetState();
}

class _LocationAddressWidgetState extends State<LocationAddressWidget> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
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
        child: const Icon(Icons.gps_fixed, color: ColorMangers.white),
      ),
      title: Text(
        widget.address,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
