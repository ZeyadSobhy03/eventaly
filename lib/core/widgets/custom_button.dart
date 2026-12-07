import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../resources/assets_manger/assets_manger.dart';
import 'package:eventaly/l10n/app_localizations.dart';


class CustomButton extends StatelessWidget {
  const CustomButton({super.key,
    required this.onPressed,
  });

  final void Function() onPressed;


  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed:onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(SvgAssets.googleIcon),
          SizedBox(width: 8.w),
          Text(
             AppLocalizations.of(context)!.google_sign_in,
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyMedium),
        ],
      ),
    );
  }
}
