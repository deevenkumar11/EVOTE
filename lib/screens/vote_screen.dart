import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/election_service.dart';

class VoteScreen extends StatelessWidget {
  const VoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final electionService = ElectionService();

    return Scaffold(
      appBar: AppBar(title: const Text("Vote")),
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
                trailing: ElevatedButton(
                  onPressed: () async {
                    await electionService.vote(candidate.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Vote Submitted!")),
                    );
                  },
                  child: const Text("Vote"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}