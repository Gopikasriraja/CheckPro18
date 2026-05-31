import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/firestore_service.dart';
import '../models/checklist_model.dart';
import 'login_screen.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
       
        backgroundColor: const Color(0xff1e1e2f),
      ),

      body: StreamBuilder<List<ChecklistModel>>(
        stream: firestoreService.getChecklists(),
        builder: (context, snapshot) {
          final checklists = snapshot.data ?? [];

          final totalChecklists = checklists.length;

          int totalTasks = 0;
          int completedTasks = 0;

          for (var checklist in checklists) {
            totalTasks += checklist.tasks.length;

            completedTasks += checklist.tasks
                .where((task) => task.completed)
                .length;
          }

          final progress = totalTasks == 0
              ? 0
              : ((completedTasks / totalTasks) * 100).toInt();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                const SizedBox(height: 20),

                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(60),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 70,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  user?.email ?? "No Email",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "UID: ${user?.uid ?? "No UID"}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 30),

                Card(
                  color: const Color(0xff1e1e2f),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
                      children: [
                        const Text(
                          "Statistics",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceAround,

                          children: [
                            _statItem(
                              totalChecklists.toString(),
                              "Checklists",
                              Colors.deepPurple,
                            ),

                            _statItem(
                              totalTasks.toString(),
                              "Tasks",
                              Colors.blue,
                            ),

                            _statItem(
                              completedTasks.toString(),
                              "Completed",
                              Colors.green,
                            ),

                            _statItem(
                              "$progress%",
                              "Progress",
                              Colors.orange,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
const SizedBox(height: 25),

Card(
  color: const Color(0xff1e1e2f),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  child: Padding(
    padding: const EdgeInsets.all(10),
    child: Consumer<ThemeProvider>(
      builder: (
        context,
        themeProvider,
        child,
      ) {
        return SwitchListTile(
          secondary: const Icon(
            Icons.dark_mode,
            color: Colors.deepPurple,
          ),
          title: const Text(
            "Dark Mode",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          value: themeProvider.isDark,
          onChanged: (value) {
            themeProvider.toggleTheme();
          },
        );
      },
    ),
  ),
),
                const SizedBox(height: 25),

                Card(
                  color: const Color(0xff1e1e2f),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: const Padding(
                    padding: EdgeInsets.all(20),

                    child: Column(
                      children: [

                        ListTile(
                          leading: Icon(
                            Icons.verified_user,
                            color: Colors.deepPurple,
                          ),

                          title: Text(
                            "Account Status",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),

                          subtitle: Text(
                            "Active",
                            style: TextStyle(
                              color: Colors.green,
                            ),
                          ),
                        ),

                        Divider(),

                        ListTile(
                          leading: Icon(
                            Icons.checklist,
                            color: Colors.deepPurple,
                          ),

                          title: Text(
                            "CheckPro User",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.logout),

                    label: const Text(
                      "Logout",
                      style: TextStyle(
                        fontSize: 16,
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),

                    onPressed: () async {
                      await FirebaseAuth.instance.signOut();

                      if (context.mounted) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const LoginScreen(),
                          ),
                          (route) => false,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statItem(
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}