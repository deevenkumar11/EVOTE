import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Results")),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("candidates")
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
                child: CircularProgressIndicator());
          }

          final candidates = snapshot.data!.docs;

          return ListView.builder(
            itemCount: candidates.length,
            itemBuilder: (context, index) {
              final candidate = candidates[index];

              return ListTile(
                title: Text(candidate['name']),
                subtitle:
                    Text("Votes: ${candidate['votes']}"),
              );
            },
          );
        },
      ),
    );
  }
}