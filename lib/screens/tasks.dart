import 'package:flutter/material.dart';
import '../data.dart';

class TasksScreen extends StatefulWidget {
  @override
  _TasksScreenState createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await DataManager.loadTasks();
    setState(() {});
  }

  void _addNewTask() {
    if (_titleController.text.isEmpty) return;

    setState(() {
      DataManager.tasks.add({
        "title": _titleController.text,
        "date": _dateController.text.isEmpty ? "No date" : _dateController.text,
        "desc": _descController.text,
        "isDone": false,
      });
      DataManager.saveTasks();
    });

    _titleController.clear();
    _dateController.clear();
    _descController.clear();
    Navigator.of(context).pop();
  }

  void _deleteTask(int index) {
    setState(() {
      DataManager.tasks.removeAt(index);
      DataManager.saveTasks();
    });
  }

  void _toggleTaskStatus(int index) {
    setState(() {
      bool currentStatus = DataManager.tasks[index]["isDone"] ?? false;
      DataManager.tasks[index]["isDone"] = !currentStatus;
      DataManager.saveTasks();
    });
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Task"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: _titleController, decoration: const InputDecoration(labelText: "Task Name")),
                TextField(controller: _dateController, decoration: const InputDecoration(labelText: "Deadline")),
                TextField(controller: _descController, decoration: const InputDecoration(labelText: "Description")),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text("Cancel")),
            ElevatedButton(onPressed: _addNewTask, child: const Text("Add")),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    int pendingCount = DataManager.tasks.where((t) => t["isDone"] == false).length;

    return Scaffold(
      appBar: AppBar(title: const Text("Tasks & Deadlines"), backgroundColor: Colors.orange.shade800),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        backgroundColor: Colors.orange.shade800,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.orange.shade900.withOpacity(0.3)
                  : Colors.orange.shade50,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pending Tasks: $pendingCount",
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
                    ),
                    const SizedBox(height: 4),
                    const Text("Tap box to complete, Swipe to delete"),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: DataManager.tasks.isEmpty
                ? const Center(child: Text("No tasks yet"))
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: DataManager.tasks.length,
              itemBuilder: (context, index) {
                final task = DataManager.tasks[index];
                final isDone = task["isDone"] ?? false;

                return Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.endToStart,
                  onDismissed: (_) => _deleteTask(index),
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(16)),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    color: isDone ? Theme.of(context).cardColor.withOpacity(0.6) : Theme.of(context).cardColor,
                    child: ListTile(
                      leading: Checkbox(
                        value: isDone,
                        activeColor: Colors.orange,
                        onChanged: (_) => _toggleTaskStatus(index),
                      ),
                      title: Text(
                        task["title"],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          decoration: isDone ? TextDecoration.lineThrough : null,
                          color: isDone ? Colors.grey : null,
                        ),
                      ),
                      subtitle: Text("${task["date"]} • ${task["desc"]}"),
                      trailing: isDone
                          ? const Icon(Icons.check, color: Colors.green)
                          : Icon(Icons.calendar_today, size: 16, color: Colors.orange.shade700),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}