import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/checklist_model.dart';

class FirestoreService {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  final FirebaseAuth auth =
      FirebaseAuth.instance;

  final String collection = "checklists";

  // =========================
  // GET USER CHECKLISTS
  // =========================

  Stream<List<ChecklistModel>> getChecklists() {
    final user = auth.currentUser;

    if (user == null) {
      return Stream.value([]);
    }

    return firestore
        .collection(collection)
        .where(
          "userId",
          isEqualTo: user.uid,
        )
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ChecklistModel.fromMap(
          doc.data(),
        );
      }).toList();
    });
  }

  // =========================
  // ADD CHECKLIST
  // =========================

  Future<void> addChecklist(
    ChecklistModel checklist,
  ) async {
    try {
      await firestore
          .collection(collection)
          .doc(checklist.id)
          .set(
            checklist.toMap(),
          );

      print("CHECKLIST ADDED SUCCESS");
    } catch (e) {
      print("ADD CHECKLIST ERROR: $e");
    }
  }

  // =========================
  // UPDATE CHECKLIST
  // =========================

  Future<void> updateChecklist(
    ChecklistModel checklist,
  ) async {
    try {
      await firestore
          .collection(collection)
          .doc(checklist.id)
          .set(
            checklist.toMap(),
            SetOptions(
              merge: true,
            ),
          );

      print("CHECKLIST UPDATED SUCCESS");
    } catch (e) {
      print("UPDATE CHECKLIST ERROR: $e");
    }
  }

  // =========================
  // DELETE CHECKLIST
  // =========================

  Future<void> deleteChecklist(
    String id,
  ) async {
    try {
      await firestore
          .collection(collection)
          .doc(id)
          .delete();

      print("CHECKLIST DELETED");
    } catch (e) {
      print("DELETE ERROR: $e");
    }
  }

  // =========================
  // GET TOTAL CHECKLIST COUNT
  // =========================

  Future<int> getChecklistCount() async {
    final user = auth.currentUser;

    if (user == null) return 0;

    final snapshot = await firestore
        .collection(collection)
        .where(
          "userId",
          isEqualTo: user.uid,
        )
        .get();

    return snapshot.docs.length;
  }

  // =========================
  // GET COMPLETED CHECKLIST COUNT
  // =========================

  Future<int> getCompletedCount() async {
    final user = auth.currentUser;

    if (user == null) return 0;

    final snapshot = await firestore
        .collection(collection)
        .where(
          "userId",
          isEqualTo: user.uid,
        )
        .where(
          "completed",
          isEqualTo: true,
        )
        .get();

    return snapshot.docs.length;
  }
}