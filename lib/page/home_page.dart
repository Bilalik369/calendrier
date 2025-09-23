import 'package:flutter/material.dart';
import 'package:matache/utils/todo_liste.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();

  List<List<dynamic>> toDoListe = [
    ['learn flutter', false],
    ['learn java', false],
    ['learn javascript', false],
  ];

  
  void checkboxChanged(int index) {
    setState(() {
      toDoListe[index][1] = !toDoListe[index][1];
    });
  }

 
  void saveNewTask() {
    if (_controller.text.isEmpty) return; 
    setState(() {
      toDoListe.add([_controller.text, false]);
      _controller.clear(); 
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFC29B),
      appBar: AppBar(
        title: const Text('To Do'),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFECC0),
        foregroundColor: const Color(0xFF0B95E8),
      ),
      body: ListView.builder(
        itemCount: toDoListe.length,
        itemBuilder: (BuildContext context, int index) {
          return TodoListe(
            taskName: toDoListe[index][0],
            taskCompleted: toDoListe[index][1],
            onChanged: (value) => checkboxChanged(index),
          );
        },
      ),
      floatingActionButton: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "Add a new task",
                  filled: true,
                  fillColor: const Color(0xFFFFECC0),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 163, 101, 230),
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ),
          FloatingActionButton(
            onPressed: saveNewTask,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
