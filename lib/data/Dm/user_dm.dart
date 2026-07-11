import 'event_Dm.dart';

class UserDm {
  static UserDm? currentUser;
  String id;
  final String name;
  final String email;
  final String password;
  List<String> eventFavouriteId;

  UserDm({
    required this.id ,
    required this.name,
    required this.email,
    required this.password,
    required this.eventFavouriteId,
  });

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "password": password,
    "eventFavouriteId": eventFavouriteId,
  };

  UserDm.fromJson(Map<String, dynamic> json)
    : this(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        password: json["password"],
        eventFavouriteId: (json["eventFavouriteId"] as List<dynamic>).map((e) => e.toString(),).toList(),
      );
}
