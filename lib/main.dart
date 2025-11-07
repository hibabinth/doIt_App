import 'package:doit_app/db/db_models.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:doit_app/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  // await Hive.deleteBoxFromDisk('userBox');
  // await Hive.deleteBoxFromDisk('taskBox');
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(TaskModelAdapter());
  Hive.registerAdapter(ListModelAdapter());
  Hive.registerAdapter(ListItemModelAdapter());
  Hive.registerAdapter(EventModelAdapter());
  Hive.registerAdapter(NoteModelAdapter());

  await Hive.openBox<UserModel>('userBox');
  await Hive.openBox<TaskModel>('taskBox');
  await Hive.openBox<ListModel>('listBox');
  await Hive.openBox<EventModel>('eventBox');
  await Hive.openBox<NoteModel>('noteBox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
