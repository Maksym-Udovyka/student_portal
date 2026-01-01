import 'package:flutter/material.dart';
import '../data.dart'; // Імпорт

class HealthScreen extends StatefulWidget {
  @override
  _HealthScreenState createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {
  bool water = false;
  bool breakTime = false;
  bool eyes = false;
  bool stretch = false;

  @override
  void initState() {
    super.initState();
    _loadHabits();
  }

  Future<void> _loadHabits() async {
    water = await DataManager.loadHabit('habit_water');
    breakTime = await DataManager.loadHabit('habit_break');
    eyes = await DataManager.loadHabit('habit_eyes');
    stretch = await DataManager.loadHabit('habit_stretch');
    setState(() {});
  }

  void _updateHabit(String key, bool value, Function(bool) updateState) {
    setState(() {
      updateState(value);
    });
    DataManager.saveHabit(key, value);
  }

  @override
  Widget build(BuildContext context) {
    int completedCount = [water, breakTime, eyes, stretch].where((b) => b).length;
    double progress = completedCount / 4;

    return Scaffold(
      appBar: AppBar(title: const Text("Health & Focus"), backgroundColor: Colors.teal),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          LinearProgressIndicator(value: progress, minHeight: 10, color: Colors.teal, backgroundColor: Colors.teal.shade100),
          const SizedBox(height: 20),

          const Text("Today's Habits", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

          _buildHabitTile("Drink Water", Icons.local_drink, water, 'habit_water', (v) => water = v),
          _buildHabitTile("Take a Break", Icons.timer, breakTime, 'habit_break', (v) => breakTime = v),
          _buildHabitTile("Eye Exercise", Icons.remove_red_eye, eyes, 'habit_eyes', (v) => eyes = v),
          _buildHabitTile("Stretch", Icons.accessibility_new, stretch, 'habit_stretch', (v) => stretch = v),
        ],
      ),
    );
  }

  Widget _buildHabitTile(String title, IconData icon, bool value, String key, Function(bool) setter) {
    return CheckboxListTile(
      value: value,
      title: Text(title),
      secondary: Icon(icon, color: Colors.teal),
      activeColor: Colors.teal,
      onChanged: (v) => _updateHabit(key, v!, setter),
    );
  }
}