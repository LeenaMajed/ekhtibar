import 'package:flutter/material.dart';
//import 'questions.dart';
import 'app_brain.dart';
import 'package:rflutter_alert/rflutter_alert.dart';
AppBrain appBrain = AppBrain();// create object from class AppBrain
//List<Question> questionBank = appBrain.questionBank; // access to questionBank list in AppBrain  qw
void main() {
  runApp(ExamApp());
}

class ExamApp extends StatelessWidget {  
  const ExamApp({super.key});

  @override // Override the build method to create the UI
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(
          backgroundColor: Colors.grey,
          title: Text("اختبار"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ExamPage(),
        ),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  //List<Widget> answerResult=[];
  // List<Padding> answerResult=[

  List<Padding> answerResult = [];    
    int score = 0; // to count the correct answers
  void checkAnswer(bool userAnswer) {
    bool correctAnswer = appBrain.getQuestionAnswer();// access to questionBank list in AppBrain or above qw
    setState(() {
      if (userAnswer == correctAnswer) {
        score++;
        answerResult.add(Padding(
          padding: const EdgeInsets.all(3.0),
          child: Icon(Icons.thumb_up_alt_rounded, color: Colors.green),
        ));
      } else {
        answerResult.add(Padding(
          padding: const EdgeInsets.all(3.0),
          child: Icon(Icons.thumb_down_alt_rounded, color: Colors.red),
        ));
      }
      if(appBrain.isFinished()==true){
       Alert(
      context: context,
      type: AlertType.error,
      title: "انتهى الاختبار",
      desc: "لقد أجبت على $score أسئلة صحيحة من أصل 7 أسئلة ",
      buttons: [
        DialogButton(
          child: Text(
            "ابدأ من جديد",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          onPressed: () => Navigator.pop(context),
          width: 120,
        )
      ],
    ).show();
    appBrain.reset();
    answerResult=[];
    score=0;
      }
      else{
      appBrain.nextQuestion();}
    });
  }

 

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: answerResult,
        ),
        Expanded(
          //image and text
          flex: 5,
          child: Column(
            children: [
              Image.asset(appBrain.getQuestionImage()),
              SizedBox(height: 20.0),
              Text(
                appBrain.getQuestionText(),
                style: TextStyle(fontSize: 24.0),
                textAlign: TextAlign.center,
              )
            ],
          ),
        ),
        Expanded(
          child: Padding(
            //buttons 1
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.indigo,
              ),
              child: Text(
                "صح",
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
              onPressed: () {
                checkAnswer(true);
              },
            ),
          ),
        ),
        Expanded(
          child: Padding(
            //buttons 2
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepOrange,
              ),
              child: Text(
                "خطأ",
                style: TextStyle(color: Colors.white, fontSize: 20.0),
              ),
              onPressed: () {
                checkAnswer(false);
              },
            ),
          ),
        ),
      ],
    );
  }
}













  //List<Widget> answerResult=[];
 // List<Padding> answerResult=[


/*
List <String> questions=[
  "عدد الكواكب بالمجموعة الشمسية هو ثمانية كواكب",
"القطط هي حيوانات لاحمة",
"الصين موجودة في القارة الإفريقية",
"الأرض مسطحة و ليست كروية"];
int questionNumber=0;

List<String> questionImages=[
  "images/image-1.jpg",
  "images/image-2.jpg",
  "images/image-3.jpg",
  "images/image-4.jpg",
   /*"images/image-5.jpg",
   "images/image-6.jpg",
   "images/image-7.jpg",*/
];
List <bool> answers=[
  true,
  true,
  false,
  false,
  //true,
  //false,
  //true,
];*/







// Padding(
        //padding: const EdgeInsets.all(3.0),
       // child: Icon(Icons.thumb_up_alt_rounded,color: Colors.green,),
     // ),

     /* onPressed: () {
      setState(() {
        answerResult.add(Padding(
        padding: const EdgeInsets.all(3.0),
        child: Icon(Icons.thumb_up_alt_rounded, color: Colors.green),
      ));
      });*/