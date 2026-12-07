import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:eventaly/data/firebase_services/firebase_services.dart';
import 'package:material_ui/material_ui.dart';

class EventTitleWidget extends StatefulWidget {
  EventTitleWidget({super.key, required this.eventDm, required this.isFavorite});

  final EventDm eventDm;
  final bool isFavorite;

  @override
  State<EventTitleWidget> createState() => _EventTitleWidgetState();
}

class _EventTitleWidgetState extends State<EventTitleWidget> {
  late bool isFavorite = widget.isFavorite;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  widget.eventDm.title,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
            IconButton(
              onPressed: _markEventAsFav,
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            ),
          ],
        ),
      ),
    );
  }

  void _markEventAsFav() {
    setState(() {
      isFavorite = !isFavorite;
      if (isFavorite) {
        FirebaseServices.addEventToFavourite(widget.eventDm.id);
      } else {
        FirebaseServices.removeEventFromFavourite(widget.eventDm.id);
      }

    });
  }
}
