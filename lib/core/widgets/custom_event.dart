import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../data/Dm/event_Dm.dart';
import '../../providers/config_provider.dart';
import '../resources/assets_manger/assets_manger.dart';
import 'event_data_widget.dart';
import 'event_title_widget.dart';

class CustomEvent extends StatelessWidget {
  const CustomEvent({super.key, required this.event, required this.isFavorite,});

  final EventDm event;
  final bool isFavorite ;


  @override
  Widget build(BuildContext context) {
    ConfigProvider configProvider = Provider.of<ConfigProvider>(context);
    final isLight=configProvider.isLightTheme;
    return Card(
      margin: EdgeInsets.all(8.h),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: double.infinity,
        height: 203.h,
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(
          image: DecorationImage(

            image: AssetImage(
                isLight? event.category.imagePath : event.category.imageDark),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EventDateWidget(date: event.dateTime),
            Spacer(),
            EventTitleWidget(eventDm: event, isFavorite: isFavorite,),
          ],
        ),
      ),
    );
  }
}
