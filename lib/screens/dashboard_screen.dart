import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {

  final int totalChecklists;
  final int totalTasks;
  final int completedTasks;

  const DashboardScreen({

    super.key,

    required this.totalChecklists,
    required this.totalTasks,
    required this.completedTasks,
  });

  @override
  Widget build(BuildContext context) {

    double progress = 0;

    if (totalTasks > 0) {

      progress =
          completedTasks / totalTasks;
    }

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Dashboard",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            Row(

              children: [

                Expanded(

                  child: buildCard(

                    "Checklists",

                    totalChecklists.toString(),

                    Icons.checklist,

                    Colors.blue,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(

                  child: buildCard(

                    "Tasks",

                    totalTasks.toString(),

                    Icons.task,

                    Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(

              children: [

                Expanded(

                  child: buildCard(

                    "Completed",

                    completedTasks.toString(),

                    Icons.check_circle,

                    Colors.green,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(

                  child: buildCard(

                    "Pending",

                    (totalTasks -
                            completedTasks)
                        .toString(),

                    Icons.pending,

                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Card(

              elevation: 5,

              shape:
                  RoundedRectangleBorder(

                borderRadius:
                    BorderRadius.circular(
                  20,
                ),
              ),

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  20,
                ),

                child: Column(

                  children: [

                    const Text(

                      "Overall Progress",

                      style: TextStyle(

                        fontSize: 24,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    LinearProgressIndicator(

                      value: progress,

                      minHeight: 20,

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Text(

                      "${(progress * 100).toInt()}% Completed",

                      style:
                          const TextStyle(

                        fontSize: 22,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(

    String title,
    String value,
    IconData icon,
    Color color,
  ) {

    return Card(

      elevation: 5,

      shape:
          RoundedRectangleBorder(

        borderRadius:
            BorderRadius.circular(
          20,
        ),
      ),

      child: Padding(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            Icon(

              icon,

              size: 40,

              color: color,
            ),

            const SizedBox(height: 15),

            Text(

              value,

              style: const TextStyle(

                fontSize: 28,

                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
            ),
          ],
        ),
      ),
    );
  }
}