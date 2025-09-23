import 'package:flutter/material.dart';


class TodoListe extends StatelessWidget {
  const TodoListe({super.key , required this.taskName , required this.taskCompleted , required this.onChanged});

  final String taskName ;
  final bool taskCompleted ;
  final Function (bool?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
            margin: const EdgeInsets.all(8), 
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFECC0),
              borderRadius: BorderRadius.circular(10),
            ),
            child:Row(
              children: [
                Checkbox(value: taskCompleted, onChanged: onChanged),
             

            
             Text(
              taskName,
              style:  TextStyle(fontSize: 18,
              decoration: taskCompleted ? TextDecoration.lineThrough : TextDecoration.none,
              decorationColor: Colors.green,
              decorationThickness: 2,),
              
            ),
             ],
            ),
          );
  }
}