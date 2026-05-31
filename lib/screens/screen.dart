import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/notification_service.dart';
class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() =>
      _ChecklistScreenState();
}

class _ChecklistScreenState
    extends State<ChecklistScreen> {
  final TextEditingController controller =
      TextEditingController();

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  void addChecklist() async {
    if (controller.text.trim().isEmpty) {
      return;
    }

    await firestore
        .collection("checklists")
        .add({
      "title": controller.text.trim(),
      "completed": false,
      "createdAt": Timestamp.now(),
    });
await NotificationService.showNotification(
  title: "CheckPro",
  body:
      "New Checklist Created Successfully",
);
    controller.clear();

    Navigator.pop(context);
  }

  void deleteChecklist(
    String id,
  ) async {
    await firestore
        .collection("checklists")
        .doc(id)
        .delete();
  }

  void showDialogBox() {
    controller.clear();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Add Checklist",
          ),
          content: TextField(
            controller: controller,
            decoration:
                const InputDecoration(
              hintText:
                  "Checklist title",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Cancel",
              ),
            ),
            ElevatedButton(
              onPressed: addChecklist,
              child: const Text(
                "Add",
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Checklists",
        ),
      ),
      body: StreamBuilder<
          QuerySnapshot>(
        stream: firestore
            .collection(
              "checklists",
            )
            .orderBy(
              "createdAt",
              descending: true,
            )
            .snapshots(),
        builder:
            (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "Error loading data",
              ),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final docs =
              snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "No Checklists Found",
              ),
            );
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder:
                (context, index) {
              final doc =
                  docs[index];

              return Card(
                margin:
                    const EdgeInsets.all(
                  8,
                ),
                child: ListTile(
                  leading: Icon(
                    doc["completed"] ==
                            true
                        ? Icons
                            .check_circle
                        : Icons
                            .radio_button_unchecked,
                    color: doc[
                                "completed"] ==
                            true
                        ? Colors.green
                        : Colors.grey,
                  ),
                  title: Text(
                    doc["title"] ??
                        "",
                  ),
                  trailing: IconButton(
                    icon:
                        const Icon(
                      Icons.delete,
                      color:
                          Colors.red,
                    ),
                    onPressed: () {
                      deleteChecklist(
                        doc.id,
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed:
            showDialogBox,
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}