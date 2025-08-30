import 'package:advbasic/question_summary/question_summary.dart';
import 'package:advbasic/questions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultScreen extends StatelessWidget{
  const ResultScreen({super.key, required this.chooseAnswer, required this.restartQuiz});


  final void Function() restartQuiz;

  final List<String> chooseAnswer;

  List<Map<String,Object>> getSummaryData(){
    final List<Map<String, Object>> summary = [];


    for(var i =0; i< chooseAnswer.length;i++){
      summary.add({
        "question_index": i,
        "question": questions[i].questions,
        "correct_answer" : questions[i].answers[0],
        "user_answer" : chooseAnswer[i],
      });
    }

    return summary;
  }

  @override
  Widget build(context){

    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectAnswers = summaryData.where((data){
      return data['user_answer'] == data['correct_answer'];
    }).length;


    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You answered $numCorrectAnswers out of $numTotalQuestions questions correctly!",
            style: GoogleFonts.lato(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white
            ),textAlign: TextAlign.center,),
            const SizedBox(height: 30,),
            QuestionSummary(summaryData),
            const SizedBox(height: 30,),
            TextButton(onPressed: restartQuiz, child:  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.restart_alt,color: Colors.white,),
                const SizedBox(width: 10,),
                Text("Restart Quiz",
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 15
                ),textAlign: TextAlign.center,)
              ],
            ))
          ],
        ),
      ),
    );
  }
}