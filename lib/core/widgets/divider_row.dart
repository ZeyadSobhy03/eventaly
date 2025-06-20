import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DividerRow extends StatelessWidget {
  const DividerRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.only(right: 8.w),
            color: ColorMangers.blue,
            height: 1.h,
          ),
        ),
        Text( AppLocalizations.of(context)!.or, style: Theme.of(context).textTheme.bodyMedium),
        Expanded(
          child: Container(
            margin: EdgeInsets.only(left: 8.w),
            color: Theme.of(context).primaryColor,
            height: 1.h,
          ),
        ),
      ],
    );
  }
}
