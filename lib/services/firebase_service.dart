import 'package:cloud_firestore/cloud_firestore.dart';

FirebaseFirestore bd = FirebaseFirestore.instance;

Future<List> getPeople() async {
  List people = [];

  CollectionReference collectionReferencePeople = bd.collection('people');

  QuerySnapshot queryPeople = await collectionReferencePeople.get();

  for (var documento in queryPeople.docs) {
    final data = documento.data() as Map<String, dynamic>;
    final person = {"name": data['name'], "uid": documento.id};

    people.add(person);
  }

  return people;
}

// GUARDAR
Future<void> addPeople(String name) async {
  await bd.collection("people").add({"name": name});
}

// ACTUALIZAR
Future<void> updatePeople(String uid, String newName) async {
  await bd.collection("people").doc(uid).update({"name": newName});
}

// ELIMINAR
Future<void> deletePeople(String uid) async {
  await bd.collection("people").doc(uid).delete();
}
