import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/core/widgets/custom_event.dart';
import 'package:eventaly/core/widgets/custom_text_form_field.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:material_ui/material_ui.dart';

class Fav extends StatefulWidget {
  Fav({super.key});

  @override
  State<Fav> createState() => _FavState();
}

class _FavState extends State<Fav> {
  List<EventDm> favourites = [];
  List<EventDm> filteredList = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFavourites();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextField(
                onChanged: getFavouriteEventsBySearchKey,
                style: TextStyle(color: ColorMangers.blue),
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.search, color: ColorMangers.blue),
                  labelText: 'Search',
                  labelStyle: TextStyle(color: ColorMangers.blue),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: ColorMangers.red, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: ColorMangers.blue,
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: ColorMangers.blue,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemBuilder:
                      (context, index) => CustomEvent(
                        event: filteredList[index],
                        isFavorite: true,
                      ),
                  itemCount: filteredList.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  getFavourites() async {
    favourites = await FirebaseServices.getEventFavourites();
    filteredList = favourites;
    setState(() {});
  }

  void getFavouriteEventsBySearchKey(String searchKey) async {
    if (searchKey.isEmpty) {
      filteredList = favourites;
    } else {
      filteredList =
          filteredList
              .where(
                (event) =>
                    event.title.toLowerCase().contains(
                      searchKey.toLowerCase(),
                    ) ||
                    event.description.toLowerCase().contains(
                      searchKey.toLowerCase(),
                    ),
              )
              .toList();
    }
    setState(() {});
  }
}

/*

TextFormField(
                style: TextStyle(
                  color: ColorMangers.blue,
                ),
                decoration: InputDecoration(
                  fillColor: Theme.of(context).colorScheme.primaryContainer,
                  hintText: 'Search',
                  prefixIcon: Icon(
                    Icons.search,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: ColorMangers.blue, width: 1.5),
                  ),
                ),
              )
               if( searchKey.isEmpty) {
      favouriteEvents = favourites;
    } else {
      favouriteEvents = favourites
          .where((event) => event.title.toLowerCase().contains(searchKey.toLowerCase()))
          .toList();
    }
 */
