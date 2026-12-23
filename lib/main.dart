import 'package:flutter/material.dart';
import 'app_brain.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

AppBrain appBrain = AppBrain();

void main() {
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(
          backgroundColor: Colors.grey,
          title: Text(
            'إختبار',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 33,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        body: Padding(padding: const EdgeInsets.all(20.0), child: ExamPage()),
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
  List<Widget> answerResult = [];
  int rightAnswers = 0;
  int wrongAnswers = 0;

  void checkAnswer(bool userAnswer) {
    bool correctAnswer = appBrain.getQuestionAnswer();
    setState(() {
      if (userAnswer == correctAnswer) {
        rightAnswers++;
        answerResult.add(
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(3),
              child: Icon(Icons.thumb_up, color: Colors.green),
            ),
          ),
        );
      } else {
        wrongAnswers++;
        answerResult.add(
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(3),
              child: Icon(Icons.thumb_down, color: Colors.red),
            ),
          ),
        );
      }
      if (appBrain.isFinished() == true) {
        Alert(
          context: context,
          title: "انتهاء الاختبار",
          desc:
              "لقد أجبت على $rightAnswers بشكل صحيح و اجبت على $wrongAnswers بشكل خاطئ",
          buttons: [
            DialogButton(
              onPressed: () => Navigator.pop(context),
              width: 120,
              child: Text(
                "ابدا من جديد",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ],
        ).show();
        rightAnswers = 0;
        wrongAnswers = 0;
        appBrain.reset();
        answerResult = [];
      } else {
        appBrain.nextQuestion();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answerResult),
        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(appBrain.getQuestionImage()),
              SizedBox(height: 20.0),
              Text(
                appBrain.getQustionText(),
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: 'Cairo', fontSize: 24.0),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                checkAnswer(true);
              },
              child: Text(
                'صح',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                checkAnswer(false);
              },
              child: Text(
                'خطا',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
