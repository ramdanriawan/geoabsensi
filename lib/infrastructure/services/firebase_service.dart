import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geoabsensi/config.dart';
import 'package:geoabsensi/firebase_options.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseService extends GetxService {
  static Future<void> initializeFirebaseApp() async {
    FirebaseApp app = await Firebase.initializeApp(
        name: DateTime.now().microsecondsSinceEpoch.toString(),
        options: DefaultFirebaseOptions.currentPlatform);
    print('Initialized default app $app');

    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
    );
  }

  bool isDocumentListened(String documentId) {
    return listenableDocument.contains(documentId);
  }

  bool isCollectionListened(String documentId) {
    return listenableCollection.contains(documentId);
  }

  Set<String> listenableDocument = {};
  Set<String> listenableCollection = {};

  void listenDocument(String collectionId, String documentId,
      Function(Map<String, dynamic> data) onData) {
    {
      if (!canListen()) {
        return;
      }

      // pastikan usernya ada dulu

      try {
        listenableDocument.add(documentId);

        final database = FirebaseFirestore.instance.collection(collectionId);

        database.doc(documentId).snapshots().listen((event) {
          var data = event.data();

          if (data != null) {
            onData(data);
          }
        });
      } on Exception {}
    }
  }

  bool canListen() =>
      ConfigEnvironments.getEnvironments()['env'] == Environments.PRODUCTION;

  void listenCollection(
    String collectionId,
    Function(Map<String, dynamic> data,
            QueryDocumentSnapshot<Map<String, dynamic>> doc, int total)
        onData, {
    int limit = 100,
    String orderByColumn = "id",
    bool descending = true,
    Function()? onBeforeData,
    Function()? onAfterData,
  }) {
    {
      if (!canListen()) {
        return;
      }

      // pastikan usernya ada dulu

      try {
        listenableCollection.add(collectionId);

        final database = FirebaseFirestore.instance
            .collection(collectionId)
            .limit(limit)
            .orderBy(orderByColumn, descending: descending);

        database.snapshots().listen((event) {
          if (event.docs.isNotEmpty) {
            if (onBeforeData != null) {
              onBeforeData();
            }
          }

          for (var doc in event.docs) {
            onData(doc.data(), doc, event.size);
          }

          if (onAfterData != null) {
            onAfterData();
          }
        });
      } on Exception {}
    }
  }

  void getDocumentsDataByCollection(
      String collectionId, Function(Map<String, dynamic> data) onData,
      {Function(QueryDocumentSnapshot<Map<String, dynamic>> doc)? onDoc,
      int limit = 100}) {
    {
      if (!canListen()) {
        return;
      }

      // pastikan usernya ada dulu

      try {
        listenableCollection.add(collectionId);

        final database =
            FirebaseFirestore.instance.collection(collectionId).limit(limit);

        database.snapshots().forEach((event) {
          for (var doc in event.docs) {
            onData(doc.data());
          }
        });
      } on Exception {}
    }
  }

  void addDocumentData(String collectionId, Map<String, dynamic> data) {
    if (!canListen()) {
      return;
    }

    final database = FirebaseFirestore.instance.collection(collectionId);

    database.add(data);
  }

  void updateDocumentData(
      String collectionId, String documentId, Map<String, dynamic> data) {
    if (!canListen()) {
      return;
    }

    final database = FirebaseFirestore.instance.collection(collectionId);

    database.doc(documentId).update(data);
  }
}
