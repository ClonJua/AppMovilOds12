import 'package:flutter/material.dart';
import '../controllers/habit_controller.dart';
import '../models/habit.dart';

class HabitListView extends StatefulWidget {
  final HabitController controller;
  const HabitListView({Key? key, required this.controller}) : super(key: key);

  @override
  State<HabitListView> createState() => _HabitListViewState();
}

class _HabitListViewState extends State<HabitListView> {
  @override
  void initState() {
    super.initState();
    widget.controller.scheduleAllNotifications();
  }

  /// Devuelve el nivel y su color asociado
  Map<String, dynamic> getUserLevel(int puntos) {
    if (puntos <= 50) {
      return {
        "label": "🌱 Aprendiz Verde",
        "color": Colors.green,
      };
    } else if (puntos <= 100) {
      return {
        "label": "🦸 Eco-Héroe",
        "color": Colors.blue,
      };
    } else if (puntos <= 200) {
      return {
        "label": "🌍 Guardián del Planeta",
        "color": Colors.purple,
      };
    } else {
      return {
        "label": "🏆 Líder Sostenible",
        "color": Colors.orange,
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final levelData = getUserLevel(controller.points);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Eco-Hábitos Diarios"),
      ),
      body: Column(
        children: [
          // Barra de progreso
          LinearProgressIndicator(
            value: controller.progress,
            minHeight: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  "Progreso: ${(controller.progress * 100).toStringAsFixed(0)}% - "
                      "Puntos: ${controller.points}",
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(
                  "Nivel actual: ${levelData['label']}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: levelData['color'],
                  ),
                ),
              ],
            ),
          ),
          // Lista de hábitos
          Expanded(
            child: ListView.builder(
              itemCount: controller.habits.length,
              itemBuilder: (context, index) {
                final habit = controller.habits[index];
                return CheckboxListTile(
                  title: Text(habit.title),
                  value: habit.isCompleted,
                  onChanged: (value) {
                    setState(() {
                      controller.toggleHabit(habit);
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
