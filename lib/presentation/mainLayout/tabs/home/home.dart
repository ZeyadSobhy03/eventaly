
import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/core/resources/routes/routes_manger.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:eventaly/data/Dm/user_dm.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/resources/constant_manager.dart';
import '../../../../core/widgets/custom_event.dart';
import '../../../../core/widgets/custom_tab_par.dart';
import 'package:eventaly/l10n/app_localizations.dart';


import '../../../../data/Dm/category_dm.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  CategoryDM selectedCategory = ConstantManager.categories[0];

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        Container(
          height: 230.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.welcome_back,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${UserDm.currentUser!.name} 👋',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                   SizedBox(height: 30.h),
                  // Row(
                  //   children: [
                  //     const Icon(
                  //       Icons.location_on_rounded,
                  //       color: ColorMangers.white,
                  //     ),
                  //     const SizedBox(width: 4),
                  //     Consumer<ConfigProvider>(
                  //
                  //       builder: (context, provider, _)  {
                  //         final location = provider.currentLatLng;
                  //         log('Location: $location');
                  //         return  Text(
                  //             provider.address ?? provider.message,
                  //         style: Theme.of(context).textTheme.titleSmall,
                  //         );
                  //
                  //       },
                  //
                  //     ),
                  //   ],
                  // ),

                  CustomTabPar(
                    onCategoryTabClicked: (categories) {
                      setState(() {
                        selectedCategory = categories;
                      });
                    },
                    categorys: ConstantManager.categories,
                    selectedBackgroundColor: ColorMangers.white,
                    unselectedBackgroundColor: Colors.transparent,
                    selectedBackgroundColorImage: ColorMangers.blue,
                    unselectedBackgroundColorImage: ColorMangers.white,
                    selectedTextColor: ColorMangers.blue,
                    unselectedTextColor: ColorMangers.white,
                    borderColor: ColorMangers.white,
                  ),
                ],
              ),
            ),
          ),
        ),

        StreamBuilder(
          stream: FirebaseServices.getEventRealTimeUpdate(selectedCategory),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              Text(AppLocalizations.of(context)!.error);
            }
            List<EventDm> events = snapshot.data ?? [];
            return Expanded(
              child: ListView.builder(
                itemBuilder:
                    (context, index) => InkWell(
                      onTap: (){
                        final event = events[index];
                        Navigator.pushNamed(context, RouteMangers.detailScreen,
                            arguments: event);


                      },
                      child: CustomEvent(
                        event: events[index],
                        isFavorite: UserDm.currentUser!.eventFavouriteId.contains(
                          events[index].id,
                        ),
                      ),
                    ),
                itemCount: events.length,
              ),
            );
          },
        ),
      ],
    );
  }
}

/*


 FutureBuilder(
          future: FirebaseServices.getEvents(selectedCategory),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              Text('error');
            }
            List<EventDm> events = snapshot.data ?? [];
            return Expanded(
              child: ListView.builder(
                itemBuilder:
                    (context, index) => CustomEvent(event: events[index]),
                itemCount: events.length,
              ),
            );
          },
        ),
 */
