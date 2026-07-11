import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/presentation/mainLayout/tabs/fav/fav.dart';
import 'package:eventaly/presentation/mainLayout/tabs/home/home.dart';
import 'package:eventaly/presentation/mainLayout/tabs/map/map.dart';
import 'package:eventaly/presentation/mainLayout/tabs/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/resources/assets_manger/assets_manger.dart';
import '../../core/resources/routes/routes_manger.dart';
import '../create_event/create_event.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});
  @override
  State<MainLayout> createState() => _MainLayoutState();
}
class _MainLayoutState extends State<MainLayout> {
  List<Widget> tabs = [Home(), MapTab(), Fav(), Profile()];
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: buildBottomNavigationBar(),
      body: tabs[currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed:() {
          Navigator.pushNamed(context, RouteMangers.createEvent);
        },
        child: Icon(Icons.add, size: 20),
      ),
    );
  }
  Widget buildBottomNavigationBar() {
    return BottomNavigationBar(
      onTap: (index) {
        setState(() {
          currentIndex = index;
        });
      },
      currentIndex: currentIndex,
      items: [
        BottomNavigationBarItem(
          activeIcon: SvgPicture.asset(SvgAssets.home),
          label:  AppLocalizations.of(context)!.home,
          icon: SvgPicture.asset(SvgAssets.selectedHomeIcon),
        ),
        BottomNavigationBarItem(
          activeIcon: SvgPicture.asset(SvgAssets.map),
          label:  AppLocalizations.of(context)!.map,
          icon: SvgPicture.asset(SvgAssets.selectedMapIcon),
        ),
        BottomNavigationBarItem(
          activeIcon: SvgPicture.asset(SvgAssets.fav),
          label:  AppLocalizations.of(context)!.favourite,
          icon: SvgPicture.asset(SvgAssets.selectedFavIcon),
        ),
        BottomNavigationBarItem(
          activeIcon: SvgPicture.asset(SvgAssets.profile),
          label:  AppLocalizations.of(context)!.profile,
          icon: SvgPicture.asset(SvgAssets.selectedProfileIcon),
        ),
      ],
    );
  }
}
