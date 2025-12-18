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

  // static clearCollection() async {
  //   List events = await FirebaseFirestore.instance
  //       .collection(Event.collectionName)
  //       .withConverter<Event>(
  //         fromFirestore: (snapshot, options) =>
  //             Event.fromFireStore(snapshot.data()!),
  //         toFirestore: (event, options) => event.toFireStore(),
  //       )
  //       .get()
  //       .then((value) => value.docs);
  //   for (var element in events) {
  //     element.reference.delete();
  //   }
  // }

  static Future<bool> addEventToFireStore(Event event) async {
    try {
      final store = FirebaseFirestore.instance;

      final docRef = await store
          .collection(Event.collectionName)
          .add(event.toFireStore());
      await docRef.update({'id': docRef.id});
      return true;
    } catch (e) {
      return false;
    }
  }
}