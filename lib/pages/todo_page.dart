import 'package:flutter/material.dart';


class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  TextEditingController myController = TextEditingController();

  String greetingMessage = "";

  void greetUser() {
    setState(() {
    greetingMessage = "hello, "+ myController.text ;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(greetingMessage),
              TextField(
                controller: myController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "type your name.."
                ),
              ),
              ElevatedButton(onPressed: greetUser,
               child: const Text("Tap")),
            ],
          ),
        ),
      ),
    );
  }
}