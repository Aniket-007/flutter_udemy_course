import 'dart:math';

import 'package:flutter/material.dart';

final randomizer = Random();

class  DiceRollar extends StatefulWidget{

  const DiceRollar({super.key});

  @override
  State<DiceRollar> createState(){
    return _DiceRoller();
  } 
}

class _DiceRoller extends State<DiceRollar>{

  var currentDiceRoll = 2;

  
  var activeDiceImage = 'assets/images/dice-1.png';

  void rollDice(){
    //int value = randomizer.nextInt(6)+1 ;
    setState(() {
      //activeDiceImage = 'assets/images/dice-$value.png';
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context){
    return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/dice-$currentDiceRoll.png',width: 200,),
            SizedBox(height: 20,),
            TextButton(onPressed: rollDice, 
            style: TextButton.styleFrom(
              // padding: const EdgeInsets.only(top: 20),
              foregroundColor: Colors.white,
              textStyle: TextStyle(
                fontSize: 28
              )
            ),
            child: const Text("Roll Dice"),
            )
          ],
        );
  }
}