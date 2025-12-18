import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:testevent/Model/event.dart';

class Firebaseutiles {
  static CollectionReference<Event> getEventsCollection(){
 return FirebaseFirestore.instance.collection(Event.collectionName).withConverter<Event>(
      fromFirestore: (snapshot, options) => Event.fromFireStore(snapshot.data()!),
      toFirestore: (event, options) => event.toFireStore(),
    );
  }
  static Future<void> addEventToFireStore(Event event){
   var eventCollection= getEventsCollection();
   DocumentReference<Event>docRefrence= eventCollection.doc();
  event.id= docRefrence.id;
  return docRefrence.set(event);
  }
}