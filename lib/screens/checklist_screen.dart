import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/checklist_model.dart';
import '../services/firestore_service.dart';
import '../models/task_model.dart';
import '../services/notification_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'checklist_details_screen.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() =>
      _ChecklistScreenState();
}

class _ChecklistScreenState
    extends State<ChecklistScreen> {
        String searchText = "";
      String selectedCategory = "All";
      String selectedPriority = "All";
      int overdueCount = 0;

  final FirestoreService firestoreService =
      FirestoreService();

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  final TextEditingController categoryController =
      TextEditingController();

  final uuid = const Uuid();

  String priority = "Medium";
  DateTime? selectedDueDate;
  
final TextEditingController searchController =
    TextEditingController();

  // =========================
  // ADD CHECKLIST
  // =========================

  void addChecklist() async {

    if (titleController.text.trim().isEmpty) {
      return;
    }
    print("DATE CHECK = $selectedDueDate");
final checklist = ChecklistModel(
  id: uuid.v4(),
  userId: FirebaseAuth.instance.currentUser!.uid,
  title: titleController.text.trim(),
  description: descriptionController.text.trim(),
  category: categoryController.text.trim().isEmpty
      ? "General"
      : categoryController.text.trim(),
  priority: priority,
  completed: false,
  createdAt: DateTime.now(),
  dueDate: selectedDueDate,
  tasks: [],
);

    await firestoreService.addChecklist(
      checklist,
    );

    titleController.clear();

    descriptionController.clear();

    categoryController.clear();

    Navigator.pop(context);
  }

  // =========================
  // EDIT CHECKLIST
  // =========================

  void editChecklist(
    ChecklistModel checklist,
  ) {

    titleController.text =
        checklist.title;

    descriptionController.text =
        checklist.description;

    categoryController.text =
        checklist.category;

    priority = checklist.priority;

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
              const Color(0xff1e1e2f),

          title: const Text(

            "Edit Checklist",

            style: TextStyle(
              color: Colors.white,
            ),
          ),

          content: SingleChildScrollView(

            child: Column(

              mainAxisSize:
                  MainAxisSize.min,

              children: [

                TextField(

                  controller:
                      titleController,

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration:
                      InputDecoration(

                    labelText: "Title",

                    labelStyle:
                        const TextStyle(
                      color: Colors.white70,
                    ),

                    enabledBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurple,
                      ),
                    ),

                    focusedBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(

                  controller:
                      descriptionController,

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration:
                      InputDecoration(

                    labelText:
                        "Description",

                    labelStyle:
                        const TextStyle(
                      color: Colors.white70,
                    ),

                    enabledBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurple,
                      ),
                    ),

                    focusedBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                TextField(

                  controller:
                      categoryController,

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration:
                      InputDecoration(

                    labelText: "Category",

                    labelStyle:
                        const TextStyle(
                      color: Colors.white70,
                    ),

                    enabledBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurple,
                      ),
                    ),

                    focusedBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                DropdownButtonFormField<String>(

                  value: priority,

                  dropdownColor:
                      const Color(0xff1e1e2f),

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration:
                      InputDecoration(

                    labelText: "Priority",

                    labelStyle:
                        const TextStyle(
                      color: Colors.white70,
                    ),

                    enabledBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurple,
                      ),
                    ),

                    focusedBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                    ),
                  ),

                  items: [

                    "Low",
                    "Medium",
                    "High"

                  ].map((value) {

                    return DropdownMenuItem(

                      value: value,

                      child: Text(value),
                    );

                  }).toList(),

                  onChanged: (value) {

                    setState(() {

                      priority = value!;
                    });
                  },
                ),
              ],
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

              style: ElevatedButton.styleFrom(

                backgroundColor:
                    Colors.deepPurple,
              ),

              onPressed: () async {
             
 final updatedChecklist = ChecklistModel(
  id: checklist.id,
  userId: checklist.userId,
  title: titleController.text.trim(),
  description: descriptionController.text.trim(),
  category: categoryController.text.trim(),
  priority: priority,
  completed: checklist.completed,
  createdAt: checklist.createdAt,
  tasks: checklist.tasks,
);

                await firestoreService
                    .updateChecklist(
                  updatedChecklist,
                );

                Navigator.pop(context);
              },

              child: const Text(
                "Update",
              ),
            ),
          ],
        );
      },
    );
  }

  // =========================
  // SHOW ADD DIALOG
  // =========================


void showTaskDialog(
  ChecklistModel checklist,
) {
  final taskController =
      TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Add Task"),
        content: TextField(
          controller: taskController,
          decoration: const InputDecoration(
            hintText: "Task Name",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (taskController.text
                  .trim()
                  .isEmpty) {
                return;
              }

              final tasks =
                  List<TaskModel>.from(
                checklist.tasks,
              );

              tasks.add(
                TaskModel(
                  id: uuid.v4(),
                  title:
                      taskController.text
                          .trim(),
                  completed: false,
                ),
              );

            await firestoreService.updateChecklist(
  ChecklistModel(
    id: checklist.id,
    userId: checklist.userId,
    title: checklist.title,
    description: checklist.description,
    category: checklist.category,
    priority: checklist.priority,
    completed: checklist.completed,
    createdAt: checklist.createdAt,
    tasks: tasks,
  ),
);

Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      );
    },
  );
}
  void showAddDialog() {

    titleController.clear();

    descriptionController.clear();

    categoryController.clear();

    priority = "Medium";
    selectedDueDate = null;

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
              const Color(0xff1e1e2f),

          title: const Text(

            "Add Checklist",

            style: TextStyle(
              color: Colors.white,
            ),
          ),

          content: SingleChildScrollView(

            child: Column(

              mainAxisSize:
                  MainAxisSize.min,

              children: [

                TextField(

                  controller:
                      titleController,

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration:
                      InputDecoration(

                    labelText:
                        "Checklist Title",

                    labelStyle:
                        const TextStyle(
                      color: Colors.white70,
                    ),

                    enabledBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurple,
                      ),
                    ),

                    focusedBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),
ListTile(
  contentPadding: EdgeInsets.zero,
  title: Text(
    selectedDueDate == null
        ? "Select Due Date"
        : "Due: ${selectedDueDate!.day}/${selectedDueDate!.month}/${selectedDueDate!.year}",
    style: const TextStyle(color: Colors.white),
  ),
  trailing: const Icon(
    Icons.calendar_today,
    color: Colors.deepPurple,
  ),
  onTap: () async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDueDate = picked;
      });
    }
  },
),

const SizedBox(height: 15),
                TextField(

                  controller:
                      descriptionController,

                  style: const TextStyle(
                    color: Colors.white,
                  ),

                  decoration:
                      InputDecoration(

                    labelText:
                        "Description",

                    labelStyle:
                        const TextStyle(
                      color: Colors.white70,
                    ),

                    enabledBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurple,
                      ),
                    ),

                    focusedBorder:
                        OutlineInputBorder(

                      borderRadius:
                          BorderRadius.circular(12),

                      borderSide:
                          const BorderSide(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

DropdownButtonFormField<String>(
  value: "Work",
  dropdownColor: const Color(0xff1e1e2f),
  decoration: InputDecoration(
    labelText: "Category",
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  items: const [
    DropdownMenuItem(
      value: "Work",
      child: Text("Work"),
    ),
    DropdownMenuItem(
      value: "Study",
      child: Text("Study"),
    ),
    DropdownMenuItem(
      value: "Personal",
      child: Text("Personal"),
    ),
  ],
  onChanged: (value) {
    categoryController.text = value!;
  },
),

                const SizedBox(height: 15),

        DropdownButtonFormField<String>(

  value: priority,

  dropdownColor: const Color(0xff1e1e2f),

  style: const TextStyle(
    color: Colors.white,
  ),

  decoration: InputDecoration(

    labelText: "Priority",

    labelStyle: const TextStyle(
      color: Colors.white70,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Colors.deepPurple,
      ),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Colors.deepPurpleAccent,
        width: 2,
      ),
    ),
  ),

  items: const [

    DropdownMenuItem(
      value: "Low",
      child: Text("Low"),
    ),

    DropdownMenuItem(
      value: "Medium",
      child: Text("Medium"),
    ),

    DropdownMenuItem(
      value: "High",
      child: Text("High"),
    ),

  ],

  onChanged: (value) {

    setState(() {

      priority = value!;
    });
  },
),
                      ],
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

              style: ElevatedButton.styleFrom(

                backgroundColor:
                    Colors.deepPurple,
              ),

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
  Color getPriorityColor(
    String priority,
  ) {

    switch (priority) {

      case "High":
        return Colors.red;

      case "Low":
        return Colors.green;

      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xff121212),

      appBar: AppBar(

        backgroundColor:
            const Color(0xff1e1e2f),

      
        ),
      floatingActionButton:
          FloatingActionButton(

        backgroundColor:
            Colors.deepPurple,

        onPressed: showAddDialog,

        child: const Icon(Icons.add),
      ),

      body: Column(
  children: [

    Padding(
      padding: const EdgeInsets.all(15),
      child: TextField(
        controller: searchController,
        onChanged: (value) {
          setState(() {
            searchText =
                value.toLowerCase();
          });
        },
        style: const TextStyle(
          color: Colors.white,
        ),
        decoration: InputDecoration(
          hintText: "Search Checklist",
          hintStyle: const TextStyle(
            color: Colors.white70,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: Colors.white,
          ),
          filled: true,
          fillColor:
              const Color(0xff1e1e2f),
          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(12),
          ),
        ),
      ),
    ),
Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 8,
  ),
  child: Row(
    children: [

      Expanded(
        child: DropdownButtonFormField<String>(
          value: selectedCategory,
          dropdownColor: const Color(0xff1e1e2f),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xff1e1e2f),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: const [
            DropdownMenuItem(
              value: "All",
              child: Text("Category"),
            ),
            DropdownMenuItem(
              value: "Work",
              child: Text("Work"),
            ),
            DropdownMenuItem(
              value: "Personal",
              child: Text("Personal"),
            ),
            DropdownMenuItem(
              value: "Study",
              child: Text("Study"),
            ),
          ],
          onChanged: (value) {
            setState(() {
              selectedCategory = value!;
            });
          },
        ),
      ),

      const SizedBox(width: 10),

      Expanded(
        child: DropdownButtonFormField<String>(
          value: selectedPriority,
          dropdownColor: const Color(0xff1e1e2f),
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xff1e1e2f),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: const [
            DropdownMenuItem(
              value: "All",
              child: Text("Priority"),
            ),
            DropdownMenuItem(
              value: "High",
              child: Text("High"),
            ),
            DropdownMenuItem(
              value: "Medium",
              child: Text("Medium"),
            ),
            DropdownMenuItem(
              value: "Low",
              child: Text("Low"),
            ),
          ],
          onChanged: (value) {
            setState(() {
              selectedPriority = value!;
            });
          },
        ),
      ),

    ],
  ),
),
    Expanded(
      child:
          StreamBuilder<List<ChecklistModel>>(

        stream:
            firestoreService.getChecklists(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return const Center(

              child: Text(

                "No Checklists Added",

                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
              ),
            );
          }
        List<ChecklistModel> checklists =
    snapshot.data!;
    int totalCount = 0;
int completedCount = 0;
int pendingCount = 0;

for (var checklist in checklists) {

  totalCount += checklist.tasks.length;

  completedCount += checklist.tasks
      .where((task) => task.completed)
      .length;

  pendingCount += checklist.tasks
      .where((task) => !task.completed)
      .length;
}
overdueCount = checklists.where((c) {
  if (c.dueDate == null) return false;

  return c.dueDate!.isBefore(
    DateTime.now(),
  ) &&
      !c.completed;
}).length;
if (selectedCategory != "All") {
  checklists = checklists.where((checklist) {
    return checklist.category ==
        selectedCategory;
  }).toList();
}

checklists = checklists
    .where(
      (checklist) =>
          checklist.title
              .toLowerCase()
              .contains(searchText) ||
          checklist.description
              .toLowerCase()
              .contains(searchText),
    )
    .toList();
if (selectedPriority != "All") {
  checklists = checklists.where((checklist) {
    return checklist.priority ==
        selectedPriority;
  }).toList();
}
          return ListView.builder(

            padding:
                const EdgeInsets.all(15),

            itemCount:
                checklists.length,

            itemBuilder: (context, index) {

              final checklist =
                  checklists[index];
final totalTasks =
    checklist.tasks.length;

final completedTasks =
    checklist.tasks
        .where(
          (task) => task.completed,
        )
        .length;

final progress =
    totalTasks == 0
        ? 0.0
        : completedTasks / totalTasks;

              return Card(

                color:
                    const Color(0xff1e1e2f),

                shape:
                    RoundedRectangleBorder(

                  borderRadius:
                      BorderRadius.circular(16),
                ),

                margin:
                    const EdgeInsets.only(
                  bottom: 15,
                ),
                child: ListTile(
                  onTap: () {

  Navigator.push(

    context,

    MaterialPageRoute(

      builder: (_) =>
          ChecklistDetailsScreen(
        checklist: checklist,
      ),
    ),
  );
},

  leading: const Icon(
    Icons.checklist,
    color: Colors.deepPurple,
    size: 32,
  ),

  title: Row(
  children: [
    Expanded(
      child: Text(
        checklist.title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: progress == 1
            ? Colors.green
            : Colors.orange,
        borderRadius:
            BorderRadius.circular(12),
      ),
      child: Text(
        progress == 1
            ? "Done"
            : "${(progress * 100).toInt()}%",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    ),
  ],
),
 subtitle: Column(
    crossAxisAlignment:
        CrossAxisAlignment.start,

      children: [
  Text(
    checklist.description,
    ),
if (checklist.dueDate != null)
  Padding(
    padding: const EdgeInsets.only(top: 4),
    child: Text(
      "📅 Due: ${checklist.dueDate!.day}/${checklist.dueDate!.month}/${checklist.dueDate!.year}",
      style: const TextStyle(
        color: Colors.orange,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
const SizedBox(height: 5),

Text(
  "$completedTasks / $totalTasks Tasks Completed",
  style: const TextStyle(
    color: Colors.white70,
    fontSize: 12,
  ),
),
Row(
  children: [
    Chip(
      label: Text(
        "Total: $totalTasks",
      ),
    ),

    const SizedBox(width: 8),

    Chip(
      label: Text(
        "Done: $completedTasks",
      ),
      backgroundColor: Colors.green,
    ),

    const SizedBox(width: 8),

    Chip(
      label: Text(
        "Pending: ${totalTasks - completedTasks}",
      ),
      backgroundColor: Colors.orange,
    ),
  ],
),

const SizedBox(height: 10),
    const SizedBox(height: 10),
    LinearProgressIndicator(
  value: progress,
  backgroundColor: Colors.grey.shade800,
  valueColor:
      const AlwaysStoppedAnimation(
    Colors.deepPurpleAccent,
  ),
),

const SizedBox(height: 8),
  Row(
    children: [
 ElevatedButton.icon(
  onPressed: () {
    showTaskDialog(checklist);
  },
    icon: const Icon(Icons.add),
    label: const Text("Add Task"),
  ),

const SizedBox(width: 10),
Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 10,
    vertical: 4,
  ),
  decoration: BoxDecoration(
    color: getPriorityColor(
      checklist.priority,
    ),
    borderRadius:
        BorderRadius.circular(20),
  ),
  child: Text(
    checklist.priority,
    style: const TextStyle(
      color: Colors.white,
    ),
  ),
),
    

const SizedBox(width: 10),

Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 10,
    vertical: 4,
  ),
  decoration: BoxDecoration(
    color: Colors.blue,
    borderRadius:
        BorderRadius.circular(20),
  ),
  child: Text(
    checklist.category,
    style: const TextStyle(
      color: Colors.white,
    ),
  ),
),
],
), // Row

...checklist.tasks.map(
  (task) => ListTile(
    dense: true,

    leading: Checkbox(
      value: task.completed,
      activeColor: Colors.deepPurple,
      onChanged: (value) async {
        final updatedTasks =
            List<TaskModel>.from(
          checklist.tasks,
        );

        final taskIndex =
            updatedTasks.indexWhere(
          (t) => t.id == task.id,
        );

        updatedTasks[taskIndex] =
            TaskModel(
          id: task.id,
          title: task.title,
          completed:
              value ?? false,
        );

        await firestoreService
            .updateChecklist(
     ChecklistModel(
  id: checklist.id,
  userId: checklist.userId,
  title: checklist.title,
  description: checklist.description,
  category: checklist.category,
  priority: checklist.priority,
  completed: checklist.completed,
  createdAt: checklist.createdAt,
dueDate: checklist.dueDate,
tasks: updatedTasks,
)
        );
      },
    ),

    title: Text(
      task.title,
      style: TextStyle(
        color: Colors.white,
        decoration:
            task.completed
                ? TextDecoration.lineThrough
                : null,
      ),
    ),

    trailing: IconButton(
      icon: const Icon(
        Icons.delete,
        color: Colors.red,
      ),
      onPressed: () async {
        final updatedTasks =
            List<TaskModel>.from(
          checklist.tasks,
        );

        updatedTasks.removeWhere(
          (t) => t.id == task.id,
        );

        await firestoreService
            .updateChecklist(
ChecklistModel(
  id: checklist.id,
  userId: checklist.userId,
  title: checklist.title,
  description: checklist.description,
  category: checklist.category,
  priority: checklist.priority,
  completed: checklist.completed,
createdAt: checklist.createdAt,
dueDate: checklist.dueDate,
tasks: updatedTasks,
)
        );
      },
    ),
  ),
),
], // children
), // Column

  trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        icon: const Icon(
          Icons.edit,
          color: Colors.orange,
        ),
        onPressed: () {
          editChecklist(checklist);
        },
      ),
      IconButton(
        icon: const Icon(
          Icons.delete,
          color: Colors.red,
        ),
        onPressed: () async {
          await firestoreService.deleteChecklist(
            checklist.id,
          );
        },
      ),
    ],
  ), // trailing Row
  ), // ListTile
  ); // Card
              },
            );
          },
        ),
      ), // Expanded
    ], // children
  ), // Column
); // Scaffold
  }
}
    