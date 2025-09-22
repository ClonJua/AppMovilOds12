import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit.dart';
import '../services/notification_service.dart';

class HabitController {
  List<Habit> habits = [];

  int get completedCount => habits.where((h) => h.isCompleted).length;
  int get totalCount => habits.length;
  double get progress => totalCount == 0 ? 0 : completedCount / totalCount;
  int get points => completedCount * 10;

  /// Nuevo: nivel según puntos
  String get userLevel {
    if (points <= 50) {
      return "🌱 Aprendiz Verde";
    } else if (points <= 100) {
      return "🌍 Eco-Héroe";
    } else if (points <= 200) {
      return "🌳 Guardián del Planeta";
    } else {
      return "🌟 Leyenda Ecológica";
    }
  }

  /// Cambiar estado de un hábito y guardar en persistencia
  void toggleHabit(Habit habit) {
    habit.isCompleted = !habit.isCompleted;
    saveData();
  }

  /// Guardar datos en SharedPreferences
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final completed = habits.map((h) => h.isCompleted).toList();
    prefs.setStringList("habit_titles", habits.map((h) => h.title).toList());
    prefs.setStringList(
        "habit_times", habits.map((h) => h.time.toIso8601String()).toList());
    prefs.setStringList(
        "habit_completed", completed.map((c) => c.toString()).toList());
  }

  /// Cargar datos desde SharedPreferences
  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final titles = prefs.getStringList("habit_titles");
    final times = prefs.getStringList("habit_times");
    final completed = prefs.getStringList("habit_completed");

    if (titles != null && times != null && completed != null) {
      habits = List.generate(titles.length, (i) {
        return Habit(
          title: titles[i],
          time: DateTime.parse(times[i]),
          isCompleted: completed[i] == "true",
        );
      });
    } else {
      // Primera vez → hábitos por defecto
      habits = [
        Habit(
            title: "¿Hoy separaste la basura?",
            time: DateTime.now().add(Duration(seconds: 5))),
        Habit(
            title: "¿Hoy evitaste plásticos de un solo uso?",
            time: DateTime.now().add(Duration(seconds: 10))),
        Habit(
            title: "¿Hoy apagaste luces innecesarias?",
            time: DateTime.now().add(Duration(seconds: 15))),
      ];
      saveData(); // guardar iniciales
    }
  }

  /// Programar notificaciones
  void scheduleAllNotifications() {
    for (int i = 0; i < habits.length; i++) {
      final habit = habits[i];
      NotificationService.scheduleNotification(
        id: i,
        title: "Recordatorio Eco-Hábito",
        body: habit.title,
        scheduledTime: habit.time,
      );
    }
  }
}
