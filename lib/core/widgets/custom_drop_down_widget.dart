import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/color_manger/color_manger.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomDropDownWidget extends StatelessWidget {
  CustomDropDownWidget({
    super.key,
    required this.menuList,
    required this.selectedField,
    required this.onChanged,
    required this.text,
  });

  String selectedField;

  List<String> menuList;
  void Function(String?)? onChanged;
  String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(text, style: Theme.of(context).textTheme.headlineLarge),
        ),
        const SizedBox(height: 16),
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ColorMangers.blue),
          ),
          child: DropdownButton(
            style: Theme.of(context).textTheme.bodyLarge,
            value: selectedField,

            borderRadius: BorderRadius.circular(16),
            padding: REdgeInsets.symmetric(horizontal: 16),

            isExpanded: true,
            underline: const SizedBox(),
            icon: const Icon(
              Icons.arrow_drop_down,
              color: ColorMangers.blue,
              size: 44,
            ),

            items:
                menuList.map((String items) {
                  return DropdownMenuItem(value: items, child: Text(items));
                }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
