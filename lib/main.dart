import 'package:flutter/material.dart';
import 'quastion.dart';

void main() {
  runApp(const ExamApp());
}

class ExamApp extends StatelessWidget {
  const ExamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 73, 5, 0),
          title: Text(
            'من سيربح المليون',
            style: TextStyle(fontSize: 25, color: Colors.white),
          ),
        ),
        body: Padding(padding: const EdgeInsets.all(30.0), child: Exampage()),
      ),
    );
  }
}

class Exampage extends StatefulWidget {
  const Exampage({super.key});

  @override
  State<Exampage> createState() => _ExampageState();
}

class _ExampageState extends State<Exampage> {
  List<Widget> answer = [];

  void checkAnswer(bool whatuserPick) {
    bool correctAnswer = quastiongruop[quashinNum].quastionans;
    setState(() {
      if (whatuserPick == correctAnswer) {
        answer.add(
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_up, color: Colors.green),
          ),
        );
      } else {
        answer.add(
          Padding(
            padding: const EdgeInsets.all(3.0),
            child: Icon(Icons.thumb_up, color: Colors.red),
          ),
        );
      }

      quashinNum++;
    });
  }

  List<Quastion> quastiongruop = [
    Quastion(t: 'هل هذا هارد؟', i: 'images/hard.jpg', a: false),

    Quastion(t: 'هل هذا قفل رقمي؟', i: 'images/head phone.jpg', a: true),

    Quastion(t: 'هل هذه سماعة اذن عازله؟', i: 'images/kofl.jpg', a: false),
  ];

  Quastion quastion1 = Quastion(
    t: 'هل هذا هارد؟',
    i: 'images/hard.jpg',
    a: false,
  );
  Quastion quastion2 = Quastion(
    t: 'هل هذا قفل رقمي؟',
    i: 'images/kofl.jpg',
    a: true,
  );
  Quastion quastion3 = Quastion(
    t: 'هل هذه سماعة اذن عازله؟',
    i: 'images/head phone.jpg',
    a: false,
  );

  int quashinNum = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answer),
        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(quastiongruop[quashinNum].quastionImage),
              SizedBox(height: 10, width: 10),
              Text(
                quastiongruop[quashinNum].quastionText,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              // ignore: avoid_print
              onPressed: () {
                checkAnswer(true);
              },
              child: Text('صح', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              // ignore: avoid_print
              onPressed: () {
                checkAnswer(false);
                setState(() {
                  quashinNum++;
                });
              },
              child: Text('خطا', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
      ],
    );
  }
}
