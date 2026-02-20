import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ElectionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> vote(String candidateId) async {
    final uid = _auth.currentUser!.uid;

    final userRef = _firestore.collection("users").doc(uid);
    final candidateRef =
        _firestore.collection("candidates").doc(candidateId);

    await _firestore.runTransaction((transaction) async {
      final userSnapshot = await transaction.get(userRef);

      if (userSnapshot['hasVoted'] == true) {
        throw Exception("You already voted!");
      }

      transaction.update(candidateRef, {
        "votes": FieldValue.increment(1),
      });

      transaction.update(userRef, {
        "hasVoted": true,
      });
    });
  }
}