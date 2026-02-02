import 'package:flutter/cupertino.dart';
import 'package:quiz_app/question_screen.dart';
import 'package:quiz_app/start_screen.dart';

//Screen is a type, it is a name for a set of values 
enum Screen{start, question, results}


late Screen? currScreen;

class ScreenController extends StatefulWidget{
  ScreenController({required Screen nextScreen, super.key}) {
    currScreen = nextScreen;
  }

  @override
  State<ScreenController> createState() => _ScreenControllerState();
}

class _ScreenControllerState extends State<ScreenController> {

  List <String> selectedAnswer = []; 

  void switchScreen() {
    setState((){
    if (currScreen == Screen.start){
      currScreen = Screen.question;
    }
  });
  }

  void chooseAnswer(String answer){
    selectedAnswer.add(answer);
  }

  @override
  Widget build(BuildContext context){
     if (currScreen == Screen.start){
      currScreen = Screen.question; //prepare for the next screen 
      return StartScreen(switchScreen);
    }
    else if (currScreen == Screen.question){
      return QuestionScreen(chooseAnswer);
    }
  
    return const Placeholder();
  }
}