import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eventaly/core/resources/constant_manager.dart';
import 'package:eventaly/data/Dm/category_dm.dart';

class EventDm {
  String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final CategoryDM category;
  final double lat;
  final double lng;
  final String userId;
  final String address ;

  EventDm({
    this.id = "",
    required this.title,
    required this.description,
    required this.dateTime,
    required this.category,
    this.lat = 0.0,
    this.lng = 0.0,
    required this.userId,
    required this.address ,
  });

  // انا مستخدم id عشان مثلا عاوز اغير او اعدل هجيب دا الزاي وبالتالي عن طريق id
  EventDm.fromJson(Map<String, dynamic> josn)
    : this(
        id: josn["id"],
        description: josn["description"],
        title: josn["title"],
        dateTime: (josn["dateTime"] as Timestamp).toDate(),
        category: ConstantManager.categoriesWithoutAll.firstWhere(
          (category) => category.id == josn["categoryId"],
        ),
        lat: josn["lat"]?.toDouble() ?? 0.0,
        lng: josn["long"]?.toDouble() ?? 0.0,
        userId: josn["userId"] ?? "",
        address: josn["address"] ?? "",
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "categoryId": category.id,
    "dateTime": Timestamp.fromDate(dateTime),
    "lat": lat,
    "long": lng,
    "userId": userId,
    "address": address,
  };
}
