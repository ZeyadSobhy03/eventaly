import 'package:eventaly/core/extension/date_extension.dart';
import 'package:eventaly/core/extension/text_ex.dart';
import 'package:eventaly/core/resources/constant_manager.dart';
import 'package:eventaly/core/widgets/custom_tab_par.dart';
import 'package:eventaly/data/Dm/category_dm.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:eventaly/l10n/app_localizations.dart';
import '../../core/resources/color_manger/color_manger.dart';
import '../../core/widgets/custom_text_button.dart';
import '../../core/widgets/custom_text_form_field.dart';

class EditEvent extends StatefulWidget {
  const EditEvent({super.key, required this.eventDm});

  final EventDm eventDm;

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  CategoryDM selectedCategory = ConstantManager.categoriesWithoutAll.first;
  final TextEditingController eventTitleController = TextEditingController();
  final TextEditingController eventDescriptionController = TextEditingController();
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();


  @override
  Widget build(BuildContext context) {
    void onCategoryTabClicked(CategoryDM category) {
      setState(() {
        selectedCategory = category;
        // print('Selected category: ${category.categoryName} --- ${category.id}');
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Event'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(child: Image.asset(selectedCategory.imagePath)),
              SizedBox(height: 8.0.h),
              CustomTabPar(
                onCategoryTabClicked: onCategoryTabClicked,
                borderColor: ColorMangers.blue,
                selectedBackgroundColor: ColorMangers.blue,
                unselectedBackgroundColor: ColorMangers.white,
                selectedBackgroundColorImage: ColorMangers.white,
                unselectedBackgroundColorImage: ColorMangers.blue,
                selectedTextColor: ColorMangers.white,
                unselectedTextColor: ColorMangers.blue,
                categorys: ConstantManager.categoriesWithoutAll,
              ),
              SizedBox(height: 16.0.h),
              Text(
                AppLocalizations.of(context)!.title,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              CustomTextFormField(
                validator: (input) {
                  if (input == null || input.trim().isEmpty) {
                    return "plz, enter correct title";
                  }
                  if (input.viewInputAfterTrimmed.length < 3) {
                    return "plz, enter title more than 3 char";
                  }
                  return null;
                },
                controller: eventTitleController,
                text: AppLocalizations.of(context)!.event_title,
                predixIcons: Icons.title,
                isSecure: false,
                onClick: () {},
              ),
              SizedBox(height: 8.h),
              Text(
                AppLocalizations.of(context)!.description,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              SizedBox(height: 8.h),
              CustomTextFormField(
                validator: (input) {
                  if (input == null || input.trim().isEmpty) {
                    return "plz, enter correct description";
                  }
                  if (input.length < 6) {
                    return "plz, enter description more than 6 char";
                  }
                  if (input.viewInputAfterTrimmed.length < 6) {
                    return "plz, enter description more than 6 char";
                  }
                  return null;
                },
                controller: eventDescriptionController,
                maxLines: 5,
                text: AppLocalizations.of(context)!.event_description,
                predixIcons: null,
                isSecure: false,
                onClick: () {},
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Row(
                    children: [
                      Icon(Icons.date_range),
                      SizedBox(width: 8.w),
                      Text(
                        selectedDate.toFormatDate,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  Expanded(
                    child: CustomTextBottom(
                      onPress: _chooseDate,

                      text: AppLocalizations.of(context)!.choose_date,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _chooseDate() async {
    selectedDate =
        await showDatePicker(
          context: context,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(Duration(days: 365)),
        ) ??
            DateTime.now();
    setState(() {});
  }
}
