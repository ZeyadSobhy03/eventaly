import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/Dm/category_dm.dart';
import '../resources/color_manger/color_manger.dart';
import 'custom_tab.dart';

class CustomTabPar extends StatefulWidget {
  const CustomTabPar({
    super.key,
    required this.categorys,
    required this.selectedBackgroundColor,
    required this.unselectedBackgroundColor,
    required this.selectedBackgroundColorImage,
    required this.unselectedBackgroundColorImage,
    required this.selectedTextColor,
    required this.unselectedTextColor,
    required this.borderColor,
    required this.onCategoryTabClicked,
    this.initialIndex = 0,
  });

  final Color selectedBackgroundColor;
  final Color unselectedBackgroundColor;
  final Color selectedBackgroundColorImage;
  final Color unselectedBackgroundColorImage;
  final Color selectedTextColor;
  final Color unselectedTextColor;
  final Color borderColor;
  final Function(CategoryDM)onCategoryTabClicked;
  final int initialIndex ;

  final List<CategoryDM> categorys;

  @override
  State<CustomTabPar> createState() => _CustomTabParState();
}

class _CustomTabParState extends State<CustomTabPar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int currentIndex = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    currentIndex= widget.initialIndex;
    ;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: widget.categorys.length,
          child: TabBar(
            onTap:_onTabItemClicked,
            labelStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            isScrollable: true,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
              color: ColorMangers.white,
              borderRadius: BorderRadius.circular(20),
            ),
            tabs: List.generate(widget.categorys.length, (index) {
              return CustomTab(

                selectedBackgroundColor: widget.selectedBackgroundColor,
                unselectedBackgroundColor: widget.unselectedBackgroundColor,
                selectedBackgroundColorImage:widget.selectedBackgroundColorImage,
                unselectedBackgroundColorImage: widget.unselectedBackgroundColorImage,
                selectedTextColor: widget.selectedTextColor,
                unselectedTextColor: widget.unselectedTextColor,
                borderColor: widget.borderColor,
                categoryDM: widget.categorys[index],
                isSelected: index == currentIndex,
              );
            }),
          ),
        ),
      ],
    );
  }
  void _onTabItemClicked(int newIndex) {
    setState(() {
      currentIndex = newIndex;
    });
    widget.onCategoryTabClicked(widget.categorys[newIndex]);


  }
}
