import 'package:cloud_firestore/cloud_firestore.dart';

class CardsDb {
  static FirebaseFirestore db = FirebaseFirestore.instance;

  static CollectionReference<Map<String, dynamic>> get cards =>
      db.collection('cards');
}
