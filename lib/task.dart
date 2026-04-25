import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class Task extends StatefulWidget {
  const Task({super.key});

  @override
  State<Task> createState() => _TaskState();
}

class _TaskState extends State<Task> {
  List<Map<String, dynamic>> tasks = [];

  final TextEditingController _taskController = TextEditingController();

  // Load tasks when app starts
  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  //  SAVE TASKS
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    String data = jsonEncode(tasks);
    await prefs.setString("tasks", data);
  }

  // LOAD TASKS
  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("tasks");

    if (data != null) {
      setState(() {
        tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
      });
    }
  }

  // ---- Dialog for adding new task ----
  void addTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Task"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _taskController,
                decoration: const InputDecoration(
                  label: Text("Task"),
                  hintText: "Enter your task",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (_taskController.text.isNotEmpty) {
                  setState(() {
                    tasks.add({"task": _taskController.text, "done": false});
                  });
                  saveTasks(); // SAVE
                  _taskController.clear();
                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 300,
              width: 335,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey[200],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + Add Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Daily Tasks",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: Colors.blueAccent,
                          size: 30,
                        ),
                        onPressed: addTaskDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Task List
                  Expanded(
                    child: ListView(
                      children: tasks.map((task) {
                        return Row(
                          children: [
                            Checkbox(
                              value: task["done"],
                              onChanged: (val) {
                                setState(() {
                                  task["done"] = val!;
                                });
                                saveTasks(); //  SAVE
                              },
                            ),
                            Expanded(
                              child: Text(
                                "${task["task"]}",
                                style: TextStyle(
                                  decoration: task["done"]
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
