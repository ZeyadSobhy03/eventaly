import 'package:eventaly/core/extension/date_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../resources/color_manger/color_manger.dart';

class EventDateWidget extends StatelessWidget {
  const EventDateWidget({super.key, required this.date});
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Column(
            children: [
              Text(
                date.day.toString(),
                style: Theme.of(context).textTheme.bodyLarge
              ),
              Text(
                date.getMonthFromDate,
                style: Theme.of(context).textTheme.bodyLarge
              ),
            ],
          ),
        ),
      ),
    );
  }

}
