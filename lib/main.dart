import 'package:flutter/material.dart';
import 'package:vcard_scanner/services/notification_service.dart';
import 'controllers/habit_controller.dart'; // importa tu HabitController
import 'views/habit_list_view.dart';
import 'controllers/habit_controller.dart' show NotificationService;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();

  final controller = HabitController();
  await controller.loadData(); // ✅ cargar antes de mostrar la UI
  controller.scheduleAllNotifications(); // ✅ programar notificaciones con la data cargada

  runApp(MyApp(controller: controller));
}

class MyApp extends StatelessWidget {
  final HabitController controller;
  const MyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HabitListView(controller: controller),
    );
  }
}


