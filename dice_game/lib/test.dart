import 'package:flutter/material.dart';
import 'package:dice_game/gradient_container.dart';

void main() {
  runApp(MaterialApp(home: Scaffold(
    body: 
    // GradientContainer(
    //   Color.fromARGB(255, 238, 10, 10),
    //   Color.fromARGB(255, 231, 95, 95),
    //   Color.fromARGB(255, 238, 20, 67)
    //   ),

    // GradientContainer.purple()
      GradientContainer(
      colors: [Color.fromARGB(255, 238, 10, 10),Color.fromARGB(255, 231, 95, 95),Color.fromARGB(255, 238, 20, 67)],
      )
      )));
}

