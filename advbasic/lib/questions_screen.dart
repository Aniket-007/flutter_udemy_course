import 'package:advbasic/answer_button.dart';
import 'package:advbasic/questions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key,required this.onSelectAnswer});

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionsScreen> {

  var channel = const MethodChannel("bad");

showToast(){
  channel.invokeMethod("ShowToast",{'message':"My Name is Aniket"});
}

var currentQuestionIndex = 0;

void answerQuestion(String answer){

  widget.onSelectAnswer(answer);
  // currentQuestionIndex = currentQuestionIndex + 1;
  // currentQuestionIndex += 1;
  setState(() {
    currentQuestionIndex++;  
  });
  
}

  @override
  Widget build(context) {
    final currentQuestions = questions[currentQuestionIndex];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(currentQuestions.questions,style: GoogleFonts.lato(
              color: const Color.fromARGB(255, 201, 153, 251),
              fontWeight: FontWeight.bold,
              fontSize: 24,

            ),
            textAlign: TextAlign.center,),
            const SizedBox(height: 20),
            ...currentQuestions.getShuffledAnswers().map((answer) {
              return AnswerButton(answers: answer, onTap: (){
                answerQuestion(answer);
              },
              );
            }),
          ],
        ),
      ),
    );
  }
}
