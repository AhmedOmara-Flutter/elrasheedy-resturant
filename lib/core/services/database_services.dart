import 'package:elrasheedy_market/core/utils/app_imports.dart';

import 'database_transaction.dart';

abstract class DatabaseServices {
  Future<String> addData({
    required String path,
    required Map<String, dynamic> data,
    String? uId,
  });
  String generateId({
    required String path,
  });

  Future<String> createDataIfNotExists({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
  });
  Future<dynamic> getData({
    required String path,
    String? uId,
    Map<String, dynamic>? query,
  });

  Stream<dynamic> getStreamData({
    required String path,
    String? uId,
    Map<String, dynamic>? query,
  });

  Future<void> deleteData({required String path, required String uId});

  Future<bool> checkExists({required String path, required String uId});

  Future<void> updateData({
    required String path,
    required Map<String, dynamic> data,
    required String docId,
  });

  Future<void> reAuthenticate({
    required String email,
    required String password,
  });

  Future<void> deleteCollection(String collectionName);

  Future<bool> createDataIfAbsent({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
  });

  Future<T> runTransaction<T>(
      Future<T> Function(DatabaseTransaction transaction) action,
      );
}

class FirestoreDatabase implements DatabaseServices {
  @override
  Future<String> addData({
    required String path,
    required Map<String, dynamic> data,
    String? uId,
  }) async
  {
    try {
      if (uId != null) {
        await FirebaseFirestore.instance.collection(path).doc(uId).set(data);
        return uId;
      } else {
        final docRef = await FirebaseFirestore.instance.collection(path).add(data);
        data['id'] = docRef.id;
        await docRef.update(data);
        return docRef.id;
      }
    } on Exception catch (e) {
      throw (e.toString());
    }
  }

  @override
  Future<dynamic> getData({
    required String path,
    String? uId,
    Map<String, dynamic>? query,
  }) async
  {
    try {
      if (uId != null) {
        final user = await FirebaseFirestore.instance
            .collection(path)
            .doc(uId)
            .get();
        if (!user.exists || user.data() == null) {
          throw Exception('المستخدم ليس موجود في قاعده البيانات');
        }
        return user.data() as Map<String, dynamic>;
      } else {
        Query<Map<String, dynamic>> data = FirebaseFirestore.instance
            .collection(path);

        if (query != null) {
          final limit = query['limit'];
          final orderBy = query['orderBy'];
          final descending = query['descending'];
          final startAt = query['startAt'];
          final endAt = query['endAt'];
          final where = query['where'];
          final isEqualTo = query['isEqualTo'];

          if (where != null) {
            data = data.where(where, isEqualTo: isEqualTo);
          }
          if (orderBy != null) {
            data = data.orderBy(orderBy, descending: descending);
          }
          if (limit != null) {
            data = data.limit(limit);
          }
          if (startAt != null) {
            data = data.startAt([startAt]);
          }
          if (endAt != null) {
            data = data.endAt([endAt]);
          }
        }

        var result = await data.get();
        return result.docs.map((user) {
          return {'id': user.id, ...user.data()};
        }).toList();
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<bool> checkExists({required String path, required String uId}) async {
    final doc = await FirebaseFirestore.instance
        .collection(path)
        .doc(uId)
        .get();

    return doc.exists;
  }

  @override
  Future<void> deleteData({required String path, required String uId}) async {
    await FirebaseFirestore.instance.collection(path).doc(uId).delete();
  }

  @override
  Future<void> updateData({
    required String path,
    required Map<String, dynamic> data,
    required String docId,
  }) async
  {
    final userRef = FirebaseFirestore.instance.collection(path).doc(docId);
    await userRef.update(data);
  }

  @override
  Future<void> reAuthenticate(
      {required String email, required String password}) async
  {
    final user = FirebaseAuth.instance.currentUser!;

    final credential = EmailAuthProvider.credential(
      email: email,
      password: password,
    );

    await user.reauthenticateWithCredential(credential);
  }

  @override
  Stream<dynamic> getStreamData(
      {required String path, String? uId, Map<String, dynamic>? query}) async*
  {
    try {
      if (uId != null) {
        await for (final data in FirebaseFirestore.instance
            .collection(path)
            .doc(uId)
            .snapshots()) {
          if (!data.exists || data.data() == null) {
            yield null;
          } else {
            yield data.data() as Map<String, dynamic>;
          }
        }
      } else {
        Query<Map<String, dynamic>> data = FirebaseFirestore.instance
            .collection(path);

        if (query != null) {
          final limit = query['limit'];
          final orderBy = query['orderBy'];
          final descending = query['descending'];
          final startAt = query['startAt'];
          final endAt = query['endAt'];
          final where = query['where'];
          final isEqualTo = query['isEqualTo'];

          if (where != null) {
            data = data.where(where, isEqualTo: isEqualTo);
          }
          if (orderBy != null) {
            data = data.orderBy(orderBy, descending: descending);
          }
          if (limit != null) {
            data = data.limit(limit);
          }
          if (startAt != null) {
            data = data.startAt([startAt]);
          }
          if (endAt != null) {
            data = data.endAt([endAt]);
          }
        }
        await for (var snapshot in data.snapshots()) {
          yield snapshot.docs.map((e) {
            return {'id': e.id, ...e.data()};
          }).toList();
        }
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> deleteCollection(String collectionName) async {
    final snapshot = await FirebaseFirestore.instance.collection(collectionName).get();

    final batch = FirebaseFirestore.instance.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }

  @override
  String generateId({
    required String path,
  }) {
    return FirebaseFirestore.instance
        .collection(path)
        .doc()
        .id;
  }

  @override
  Future<String> createDataIfNotExists({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    final docRef = FirebaseFirestore.instance
        .collection(path)
        .doc(docId);

    await FirebaseFirestore.instance.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);

      if (snapshot.exists) {
        return;
      }

      transaction.set(docRef, data);
    });

    return docId;
  }

  @override
  Future<bool> createDataIfAbsent({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    final docRef = FirebaseFirestore.instance.collection(path).doc(docId);

    return FirebaseFirestore.instance.runTransaction<bool>(
          (transaction) async {
        final snapshot = await transaction.get(docRef);

        if (snapshot.exists) {
          return false;
        }

        transaction.set(docRef, data);
        return true;
      },
    );
  }

  //خاص عشان بس نحفظ حاله الاوردرات
  @override
  Future<T> runTransaction<T>(
      Future<T> Function(DatabaseTransaction transaction) action,
      ) {
    return FirebaseFirestore.instance.runTransaction<T>(
          (transaction) async {
        return action(
          FirestoreDatabaseTransaction(transaction),
        );
      },
    );
  }
}

//خاص عشان بس نحفظ حاله الاوردرات
class FirestoreDatabaseTransaction implements DatabaseTransaction {
  final Transaction _transaction;

  FirestoreDatabaseTransaction(this._transaction);

  @override
  Future<Map<String, dynamic>?> get({
    required String path,
    required String docId,
  }) async {
    final snapshot = await _transaction.get(
      FirebaseFirestore.instance.collection(path).doc(docId),
    );

    return snapshot.data();
  }

  @override
  void set({
    required String path,
    required String docId,
    required Map<String, dynamic> data,
    bool merge = false,
  }) {
    final reference =
    FirebaseFirestore.instance.collection(path).doc(docId);

    _transaction.set(
      reference,
      data,
      merge ? SetOptions(merge: true) : null,
    );
  }
}