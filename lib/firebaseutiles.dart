import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:testevent/Model/event.dart';

class FirebaseUtiles {
  static CollectionReference<Event> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore: (
          DocumentSnapshot<Map<String, dynamic>> snapshot,
          SnapshotOptions? options,
          ) {
        print('01');
        // This remains the same
        return Event.fromFireStore(snapshot.data()!, snapshot.id);
      },
      toFirestore: (Event event, SetOptions? options) {
        print('02');
        return event.toFireStore();
      },
    );
  }

  static Future<void> addEventToFireStore(Event event) async {
    print('04');
    final eventCollection = getEventsCollection();
    print('07');
    final docRef = eventCollection.doc();
    event.id = docRef.id;
    print('06');
    // This will now work because toFirestore is typed correctly
    await docRef.set(event);
    print('05');
  }
}