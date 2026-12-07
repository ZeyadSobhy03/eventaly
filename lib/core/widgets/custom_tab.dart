import 'package:eventaly/core/extension/localization_extension.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../data/Dm/category_dm.dart';
import '../resources/color_manger/color_manger.dart';
import 'package:eventaly/l10n/app_localizations.dart';

class CustomTab extends StatelessWidget {
  final CategoryDM categoryDM;
  final bool isSelected;
  final Color selectedBackgroundColor;
  final Color unselectedBackgroundColor;
  final Color selectedBackgroundColorImage;
  final Color unselectedBackgroundColorImage;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final Color borderColor;


  const CustomTab({
    super.key,
    required this.categoryDM,
    required this.isSelected,
    required this.selectedBackgroundColor,
    required this.unselectedBackgroundColor,
    required this.selectedBackgroundColorImage,
    required this.unselectedBackgroundColorImage,
    required this.selectedTextColor,
    required this.unselectedTextColor,
    required this.borderColor,


  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? selectedBackgroundColor : unselectedBackgroundColor,
        borderRadius: BorderRadius.circular(46.r),
        border: Border.all(width: 2.w, color: borderColor),
      ),

      child: Row(
        children: [
          SvgPicture.asset(
            categoryDM.iconPath,
            colorFilter: ColorFilter.mode(
              isSelected ? selectedBackgroundColorImage : unselectedBackgroundColorImage,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            AppLocalizations.of(context)!.getTranslatedCategory(categoryDM.categoryName),
            style: TextStyle(
              color: isSelected ? selectedTextColor : unselectedTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
