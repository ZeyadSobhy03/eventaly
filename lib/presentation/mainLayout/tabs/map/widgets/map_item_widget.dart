import 'package:eventaly/core/extension/location_ex.dart';
import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/config_provider.dart';
import '../../../../create_event/provider/selected_location_provider.dart';

class MapItemWidget extends StatelessWidget {
   MapItemWidget({super.key, required this.event});
  final EventDm event;
  String? address;

  @override
  Widget build(BuildContext context) {
    SelectedLocationProvider selectedLocationProvider=Provider.of<SelectedLocationProvider>(context);
    ConfigProvider configProvider = Provider.of<ConfigProvider>(context);
    final fetchedAddress  =selectedLocationProvider.selectedLocation?.getAddress();
    final isLight = configProvider.isLightTheme;

    return Card(
      margin:  REdgeInsets.all(16),
      child: Padding(
        padding:  REdgeInsets.all(8.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child:isLight? Image.asset(
                event.category.imagePath,
                fit: BoxFit.cover,
                width: 150.w,
                height: 100.w,
              ) : Image.asset(
                event.category.imageDark,
                fit: BoxFit.cover,
                width: 150.w,
                height: 100.h,
              ),
            ),
             SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    style: Theme.of(context).textTheme.titleLarge,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                   SizedBox(height: 6.h),
                  Text(
                    event.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                   SizedBox(height: 8.h),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: ColorMangers.blue,
                        size: 18,
                      ),
                       SizedBox(width: 4.w),
                      Flexible(
                        child: Text(
                          event.address,
                          style: Theme.of(context).textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
