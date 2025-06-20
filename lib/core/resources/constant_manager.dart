import '../../data/Dm/category_dm.dart';
import 'assets_manger/assets_manger.dart';

class ConstantManager {

  static List<CategoryDM> categories = [
    CategoryDM(
        id: "0",
        categoryName: "category_all",
        imagePath: ImageAssets.sports,
        imageDark: ImageAssets.sportsDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "1",
        categoryName: "category_sports",
        imagePath: ImageAssets.sports,
        imageDark: ImageAssets.sportsDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "2",
        categoryName: "category_birthday",
        imagePath: ImageAssets.birthday,
        imageDark: ImageAssets.birthdayDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "3",
        categoryName: "category_meeting",
        imagePath: ImageAssets.meeting,
        imageDark: ImageAssets.meetingDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "4",
        categoryName: "category_gaming",
        imagePath: ImageAssets.gaming,
        imageDark: ImageAssets.gamingDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "5",
        categoryName: "category_eating",
        imagePath: ImageAssets.eating,
        imageDark: ImageAssets.eatingDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "6",
        categoryName: "category_holiday",
        imagePath: ImageAssets.holiday,
        imageDark: ImageAssets.holidayDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "7",
        categoryName: "category_exhibition",
        imagePath: ImageAssets.exhibition,
        imageDark: ImageAssets.exhibitionDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "8",
        categoryName: "category_workshop",
        imagePath: ImageAssets.workshop,
        imageDark: ImageAssets.workshopDark,
        iconPath: SvgAssets.allIcon),
    CategoryDM(
        id: "9",
        categoryName: "category_bookclub",
        imagePath: ImageAssets.bookClub,
        imageDark: ImageAssets.bookClubDark,
        iconPath: SvgAssets.allIcon),
  ];

  static List<CategoryDM> categoriesWithoutAll = categories.where((element) => element.id != "0").toList();
}
