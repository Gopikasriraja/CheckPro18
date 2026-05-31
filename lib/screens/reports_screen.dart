import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/pdf_service.dart';
import 'package:printing/printing.dart';


class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser =
        FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
      
      ),

      body: currentUser == null
          ? const Center(
              child: Text(
                "User not logged in",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            )
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection("checklists")
                  .where(
                    "userId",
                    isEqualTo:
                        currentUser.uid,
                  )
                  .snapshots(),
              builder:
                  (context, snapshot) {
                if (snapshot
                        .connectionState ==
                    ConnectionState
                        .waiting) {
                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                if (!snapshot.hasData ||
                    snapshot.data!.docs
                        .isEmpty) {
                  return const Center(
                    child: Text(
                      "No Data",
                      style: TextStyle(
                        color:
                            Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  );
                }

                final docs =
                    snapshot.data!.docs;

                int totalChecklists =
                    docs.length;

                int totalTasks = 0;

                int completedTasks = 0;

                for (var doc in docs) {
                  final data = doc.data()
                      as Map<String,
                          dynamic>;

                  final tasks =
                      (data["tasks"]
                              as List<dynamic>? ??
                          []);

                  totalTasks +=
                      tasks.length;

                  completedTasks +=
                      tasks.where(
                    (task) =>
                        task["completed"] ==
                        true,
                  ).length;
                }

                int pendingTasks =
                    totalTasks -
                        completedTasks;

                double progress = 0;

                if (totalTasks > 0) {
                  progress =
                      completedTasks /
                          totalTasks;
                }

                return SingleChildScrollView(
                  child: Padding(
                    padding:
                        const EdgeInsets
                            .all(20),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        const Text(
                          "Productivity Overview",
                          
                          style:
                              TextStyle(
                            color: Colors
                                .white,
                            fontSize:
                                24,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
const SizedBox(height: 15),

SizedBox(
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () async {
    final pdfData =
    await PdfService.generateReport(
  totalChecklists: totalChecklists,
  totalTasks: totalTasks,
  completedTasks: completedTasks,
  pendingTasks: pendingTasks,
);
    await Printing.layoutPdf(
  onLayout: (format) async => pdfData,
);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "PDF Generated Successfully",
            ),
          ),
        );
      }
    },
    icon: const Icon(Icons.picture_as_pdf),
    label: const Text("Generate PDF"),
  ),
),

const SizedBox(height: 20),
                        const SizedBox(
                            height: 25),

                        buildCard(
                          title:
                              "Total Checklists",
                          value:
                              totalChecklists
                                  .toString(),
                          color:
                              Colors.blue,
                          icon: Icons
                              .assignment,
                        ),

                        const SizedBox(
                            height: 15),

                        buildCard(
                          title:
                              "Total Tasks",
                          value:
                              totalTasks
                                  .toString(),
                          color: Colors
                              .deepPurple,
                          icon: Icons
                              .list_alt,
                        ),

                        const SizedBox(
                            height: 15),

                        buildCard(
                          title:
                              "Completed Tasks",
                          value:
                              completedTasks
                                  .toString(),
                          color: Colors
                              .green,
                          icon: Icons
                              .check_circle,
                        ),

                        const SizedBox(
                            height: 15),

                        buildCard(
                          title:
                              "Pending Tasks",
                          value:
                              pendingTasks
                                  .toString(),
                          color:
                              Colors.orange,
                          icon: Icons
                              .pending,
                        ),

                        const SizedBox(
                            height: 30),

                        const Text(
                          "Overall Progress",
                          style:
                              TextStyle(
                            color: Colors
                                .white,
                            fontSize:
                                20,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        ClipRRect(
                          borderRadius:
                              BorderRadius
                                  .circular(
                                      20),
                          child:
                              LinearProgressIndicator(
                            value:
                                progress,
                            minHeight:
                                20,
                            backgroundColor:
                                Colors
                                    .white12,
                            color: Colors
                                .deepPurple,
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        Center(
                          child: Column(
                            children: [
                              Text(
                                "${(progress * 100).toStringAsFixed(0)}% Completed",
                                style:
                                    const TextStyle(
                                  color: Colors
                                      .white,
                                  fontSize:
                                      18,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),
                              const SizedBox(
                                  height:
                                      8),
                              const Text(
                                "Keep Going! 🚀",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .green,
                                  fontSize:
                                      16,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(
                            height: 40),

                        const Text(
                          "Task Distribution",
                          style:
                              TextStyle(
                            color: Colors
                                .white,
                            fontSize:
                                20,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        SizedBox(
                          height: 250,
                          child:
                              PieChart(
                            PieChartData(
                              sectionsSpace:
                                  4,
                              centerSpaceRadius:
                                  50,
                              sections: [
                                PieChartSectionData(
                                  value:
                                      completedTasks
                                              ==
                                          0
                                          ? 1
                                          : completedTasks
                                              .toDouble(),
                                  color: Colors
                                      .green,
                                  title:
                                      "$completedTasks",
                                  radius:
                                      70,
                                ),
                                PieChartSectionData(
                                  value:
                                      pendingTasks ==
                                              0
                                          ? 1
                                          : pendingTasks
                                              .toDouble(),
                                  color: Colors
                                      .orange,
                                  title:
                                      "$pendingTasks",
                                  radius:
                                      70,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget buildCard({
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding:
          const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color:
            const Color(0xff1e1e2f),
        borderRadius:
            BorderRadius.circular(
                18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor:
                color,
            child: Icon(
              icon,
              color:
                  Colors.white,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  title,
                  style:
                      const TextStyle(
                    color: Colors
                        .white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(
                    height: 5),
                Text(
                  value,
                  style:
                      const TextStyle(
                    color:
                        Colors.white,
                    fontSize: 28,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}