import 'package:eventaly/core/extension/date_extension.dart';
import 'package:eventaly/core/extension/location_ex.dart';
import 'package:eventaly/core/extension/text_ex.dart';
import 'package:eventaly/core/resources/assets_manger/assets_manger.dart';
import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/core/resources/constant_manager.dart';
import 'package:eventaly/data/Dm/category_dm.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:eventaly/data/Dm/user_dm.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../core/resources/routes/routes_manger.dart';
import '../../core/widgets/custom_elevated_button.dart';
import '../../core/widgets/custom_tab_par.dart';
import '../../core/widgets/custom_text_button.dart';
import '../../core/widgets/custom_text_form_field.dart';
import 'package:eventaly/l10n/app_localizations.dart';

import '../../data/firebase_services/firebase_services.dart';
import '../../providers/config_provider.dart';

/*

dateTime  >> date  // time   15/5/2025  6:38


 */

class CreateEvent extends StatefulWidget {
  const CreateEvent({super.key , this.eventDm});
  final EventDm ? eventDm;

  @override
  State<CreateEvent> createState() => _CreateEventState();
}

class _CreateEventState extends State<CreateEvent> {
  late TextEditingController eventTitleController;
  late TextEditingController eventDescriptionController;
  CategoryDM selectedCategory = ConstantManager.categoriesWithoutAll[0];
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  LatLng? location;
  String address ='Address not selected';

  @override
  initState() {
    super.initState();
    eventTitleController = TextEditingController();
    eventDescriptionController = TextEditingController();
    _initialEditEvent();
  }
  void _initialEditEvent() async{
    if (widget.eventDm != null) {
      // اذا كان في حدث موجود هعمله تعديل
      eventTitleController.text = widget.eventDm!.title;
      eventDescriptionController.text = widget.eventDm!.description;
      selectedCategory = widget.eventDm!.category;
      selectedDate = widget.eventDm!.dateTime;
      selectedTime = TimeOfDay.fromDateTime(widget.eventDm!.dateTime);
      location = LatLng(widget.eventDm!.lat, widget.eventDm!.lng);
      address = await location!.getAddress();  // استخدم الـ extension اللي عندك
      setState(() {});
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    eventTitleController.dispose();
    eventDescriptionController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ConfigProvider configProvider = Provider.of<ConfigProvider>(context);
    final isLight = configProvider.isLightTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text(
          widget.eventDm==null ?AppLocalizations.of(context)!.create_event : AppLocalizations.of(context)!.edit_event,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: ColorMangers.blue),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: ColorMangers.blue),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: isLight? Image.asset(selectedCategory.imagePath) :Image.asset(selectedCategory.imageDark),
                ),
                SizedBox(height: 8.h),
                CustomTabPar(
                  initialIndex: ConstantManager.categoriesWithoutAll.indexOf(selectedCategory),
                  onCategoryTabClicked: _onCategoryTabClicked,
                  categorys: ConstantManager.categoriesWithoutAll,
                  selectedBackgroundColor: ColorMangers.blue,
                  unselectedBackgroundColor: ColorMangers.white,
                  selectedBackgroundColorImage: ColorMangers.white,
                  unselectedBackgroundColorImage: ColorMangers.blue,
                  selectedTextColor: ColorMangers.white,
                  unselectedTextColor: ColorMangers.blue,
                  borderColor: ColorMangers.blue,
                ),
                SizedBox(height: 8.h),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
                SizedBox(height: 8.h),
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
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.access_time),
                        SizedBox(width: 8.w),
                        Text(
                          selectedDate.getTime,
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                    Expanded(
                      child: CustomTextBottom(
                        onPress: _showTimeDate,
                        text: AppLocalizations.of(context)!.choose_time,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                CustomElevatedButton(
                  text:
                      location == null
                          ? AppLocalizations.of(context)!.select_location
                          : address,
                  onPress: () {
                    Navigator.pushNamed(
                      context,
                      RouteMangers.selectedLocation,
                    ).then((value) async {
                      if (value != null && value is LatLng) {
                        setState(() {
                          location = value;
                        });
                        final fetchedAddress = await location!.getAddress();
                        setState(() {
                          address = fetchedAddress;
                        });

                      }
                    });
                  },
                ),
                // OutlinedButton(
                //   style: OutlinedButton.styleFrom(
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(16.r),
                //     ),
                //     side: BorderSide(color: ColorMangers.blue, width: 1.5.w),
                //   ),
                //   onPressed: () {},
                //   child: Row(children: [
                //     Icon(Icons.local_activity)
                //
                //   ]),
                // ),
                SizedBox(height: 8.h),
                CustomElevatedButton(
                  text:widget.eventDm==null? AppLocalizations.of(context)!.add_event :"Update Event",
                  onPress:widget.eventDm==null? _createEvent : _updateEvent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onCategoryTabClicked(CategoryDM category) {
    setState(() {
      selectedCategory = category;
      // print('Selected category: ${category.categoryName} --- ${category.id}');
    });
  }
void _updateEvent(){
    if (!formKey.currentState!.validate()) {
      return;
    }
    try {
      EventDm event = EventDm(
        address: address,
        userId: UserDm.currentUser!.id, // استخدم الـ id من المستخدم الحالي
        id: widget.eventDm!.id, // استخدم الـ id من الحدث الحالي
        category: selectedCategory,
        title: eventTitleController.text,
        description: eventDescriptionController.text,
        lat: location?.latitude ?? 0.0,
        lng: location?.longitude ?? 0.0,
        dateTime: selectedDate.copyWith(
          hour: selectedTime.hour,
          minute: selectedTime.minute,
        ),
      );
      FirebaseServices.updateEvent(event);
      Navigator.pop(context);
    } catch (e) {
      print(e.toString());
    }
}
  void _createEvent() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    try {
      EventDm event = EventDm(
        address: address,
        userId: UserDm.currentUser!.id, // استخدم الـ id من المستخدم الحالي
        category: selectedCategory,
        title: eventTitleController.text,
        description: eventDescriptionController.text,
        lat: location?.latitude ?? 0.0,
        lng: location?.longitude ?? 0.0,
        // user اهنا خد نسخه منها وضاف بقا الوقت الي
        dateTime: selectedDate.copyWith(
          hour: selectedTime.hour,
          minute: selectedTime.minute,
        ),
      );
      await FirebaseServices.addEventToFirebase(event);
      Navigator.pop(context);
    } catch (e) {
      print(e.toString());
    }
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

  void _showTimeDate() async {
    selectedTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now()) ??
        selectedTime;
    selectedDate.copyWith(hour: selectedTime.hour, minute: selectedTime.minute);
    setState(() {});
  }

  _selectLocation() {}


}

/*

String viewInputAfterTrimmed(String input) {
  List<String> chars = input.split("");
  chars.removeWhere((char) => char.trim().isEmpty);
  String validInput = chars.join("");
  return validInput;
}
 */
