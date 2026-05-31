import 'package:flutter/material.dart';

class TeamScreen extends StatefulWidget {

  const TeamScreen({super.key});

  @override
  State<TeamScreen> createState() =>
      _TeamScreenState();
}

class _TeamScreenState
    extends State<TeamScreen> {

  List<Map<String, dynamic>> members = [

    {
      "name": "Gopika Sri",
      "role": "Project Manager",
    },

    {
      "name": "Arun Kumar",
      "role": "Frontend Developer",
    },

    {
      "name": "Rahul",
      "role": "Backend Developer",
    },
  ];

  void addMember() {

    TextEditingController
        nameController =
        TextEditingController();

    TextEditingController
        roleController =
        TextEditingController();

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            "Add Team Member",
          ),

          content: Column(

            mainAxisSize:
                MainAxisSize.min,

            children: [

              TextField(

                controller:
                    nameController,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Member Name",
                ),
              ),

              const SizedBox(height: 20),

              TextField(

                controller:
                    roleController,

                decoration:
                    const InputDecoration(
                  labelText:
                      "Role",
                ),
              ),
            ],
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

              onPressed: () {

                if (nameController
                        .text
                        .isNotEmpty &&
                    roleController
                        .text
                        .isNotEmpty) {

                  setState(() {

                    members.add({

                      "name":
                          nameController
                              .text,

                      "role":
                          roleController
                              .text,
                    });
                  });
                }

                Navigator.pop(context);
              },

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
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Team Management",
        ),
      ),

      floatingActionButton:
          FloatingActionButton(

        onPressed: addMember,

        child: const Icon(Icons.add),
      ),

      body: ListView.builder(

        padding:
            const EdgeInsets.all(20),

        itemCount:
            members.length,

        itemBuilder:
            (context, index) {

          final member =
              members[index];

          return Card(

            elevation: 5,

            margin:
                const EdgeInsets.only(
              bottom: 15,
            ),

            shape:
                RoundedRectangleBorder(

              borderRadius:
                  BorderRadius.circular(
                20,
              ),
            ),

            child: ListTile(

              contentPadding:
                  const EdgeInsets.all(
                15,
              ),

              leading:
                  const CircleAvatar(

                radius: 28,

                backgroundColor:
                    Colors.blue,

                child: Icon(

                  Icons.person,

                  color:
                      Colors.white,
                ),
              ),

              title: Text(

                member["name"],

                style:
                    const TextStyle(

                  fontSize: 20,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              subtitle: Padding(

                padding:
                    const EdgeInsets.only(
                  top: 8,
                ),

                child: Text(

                  member["role"],

                  style:
                      const TextStyle(

                    fontSize: 16,
                  ),
                ),
              ),

              trailing:
                  IconButton(

                icon: const Icon(

                  Icons.delete,

                  color: Colors.red,
                ),

                onPressed: () {

                  setState(() {

                    members.removeAt(
                      index,
                    );
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}