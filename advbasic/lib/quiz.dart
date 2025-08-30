import 'package:advbasic/questions.dart';
import 'package:advbasic/questions_screen.dart';
import 'package:advbasic/quiz_start.dart';
import 'package:advbasic/result_screen.dart';
import 'package:flutter/material.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});


  @override
  State<Quiz> createState() => _QuizState();
}


class _QuizState extends State<Quiz>{

  List<String> selectedAnswer = [];
  // Widget? activeScreen;

  var activeScreen = "Start-Screen";
  // @override
  // void initState() {
  //   activeScreen = QuizStart(switchScreen);
  //   super.initState();
  // }

  void switchScreen(){
    setState(() {
      // activeScreen = QuestionsScreen();
      activeScreen = "Questions-Screen";
    });
  }

  void chooseAnswer(String answer){
    selectedAnswer.add(answer);
    if(selectedAnswer.length == questions.length){
      setState(() {
        activeScreen = "Result-Screen";
        // selectedAnswer = [];
      });
    }
  }

   void restartQuiz(){
      setState(() {
        selectedAnswer = [];
        activeScreen = "Questions-Screen";
      });
  }

  @override
  Widget build(BuildContext context) {

      Widget screenWidget = QuizStart(switchScreen);

      if(activeScreen == "Questions-Screen"){
        screenWidget = QuestionsScreen(onSelectAnswer: chooseAnswer,);
      } 
      if(activeScreen == "Result-Screen"){
        screenWidget = ResultScreen(chooseAnswer: selectedAnswer, restartQuiz: restartQuiz,);
      }


    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 54, 2, 63),
                Color.fromARGB(255, 228, 74, 255),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          // child: activeScreen ,
          // child: activeScreen == "Start-Screen" ? QuizStart(switchScreen) : QuestionsScreen() ,
          child: screenWidget,

        ),
      ),
    );
  }
  
}
