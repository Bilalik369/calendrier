import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  
  List<List<dynamic>> toDoListe = [
    ['learn flutter', false],
    ['learn java', false],
  ];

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
          return Container(
            margin: const EdgeInsets.all(8), 
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              toDoListe[index][0],
              style: const TextStyle(fontSize: 18),
            ),
          );
        },
      ),
    );
  }
}
