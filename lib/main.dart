import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
// import 'package:test_flutter_project/pages/first_page.dart';
import 'package:test_flutter_project/pages/home.dart';
// import 'package:test_flutter_project/pages/settings_page.dart';
// import 'package:test_flutter_project/pages/todo_page.dart';

Future<void> main() async {

  await Hive.initFlutter();

  var box = await Hive.openBox('mybox');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
      theme: ThemeData(primarySwatch: Colors.yellow),
    );
  }
}
