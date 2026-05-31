import 'package:flutter/material.dart';
import '../models/checklist_model.dart';

class ChecklistDetailsScreen extends StatelessWidget {
  final ChecklistModel checklist;

  const ChecklistDetailsScreen({
    super.key,
    required this.checklist,
  });

  @override
  Widget build(BuildContext context) {
    final totalTasks = checklist.tasks.length;

    final completedTasks = checklist.tasks
        .where((task) => task.completed)
        .length;

    final pendingTasks =
        totalTasks - completedTasks;

    final progress = totalTasks == 0
        ? 0.0
        : completedTasks / totalTasks;

    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor:
            const Color(0xff1e1e2f),
        title: Text(checklist.title),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              checklist.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight:
                    FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              color: const Color(0xff1e1e2f),

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  16,
                ),
              ),

              child: Padding(
                padding:
                    const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Description",
                      style: TextStyle(
                        color:
                            Colors.white70,
                        fontSize: 16,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 8,
                    ),

                    Text(
                      checklist.description,
                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Text(
                      "Category: ${checklist.category}",
                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Priority: ${checklist.priority}",
                      style:
                          const TextStyle(
                        color:
                            Colors.orange,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    if (checklist.dueDate !=
                        null)
                      Text(
                        "Due Date: ${checklist.dueDate!.day}/${checklist.dueDate!.month}/${checklist.dueDate!.year}",
                        style:
                            const TextStyle(
                          color:
                              Colors.red,
                          fontSize: 16,
                        ),
                      ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              "Progress ${(progress * 100).toInt()}%",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor:
                  Colors.grey.shade800,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment
                      .spaceEvenly,

              children: [

                _buildStatCard(
                  "Total",
                  totalTasks.toString(),
                  Colors.blue,
                ),

                _buildStatCard(
                  "Completed",
                  completedTasks
                      .toString(),
                  Colors.green,
                ),

                _buildStatCard(
                  "Pending",
                  pendingTasks.toString(),
                  Colors.orange,
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Tasks",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ...checklist.tasks.map(
              (task) => Card(
                color:
                    const Color(0xff1e1e2f),

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                ),

                child: ListTile(
                  leading: Icon(
                    task.completed
                        ? Icons
                            .check_circle
                        : Icons
                            .radio_button_unchecked,
                    color:
                        task.completed
                            ? Colors.green
                            : Colors.grey,
                  ),

                  title: Text(
                    task.title,
                    style:
                        const TextStyle(
                      color:
                          Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
  ) {
    return Card(
      color: const Color(0xff1e1e2f),

      child: Padding(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 15,
        ),

        child: Column(
          children: [

            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              style: const TextStyle(
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}