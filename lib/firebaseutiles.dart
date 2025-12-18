import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:testevent/Model/event.dart';

class Firebaseutiles {
  static CollectionReference<Event> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore: (snapshot, options) =>
          Event.fromFireStore(snapshot.data()!),
      toFirestore: (event, options) => event.toFireStore(),
    );
  }

  static Future<bool> addEventToFireStore(Event event) async {
    try {
      await FirebaseFirestore.instance
          .collection(Event.collectionName)
          .add(event.toFireStore());
      return true;
    } catch (e) {
      return false;
    }
  }
}