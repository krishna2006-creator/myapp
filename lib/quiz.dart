import 'package:flutter/material.dart';

class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentIndex = 0;
  int score = 0;

  List<Map<String, dynamic>> questions = [
    {
      "question": "What is Flutter?",
      "options": ["Programming Language", "SDK", "Database", "OS"],
      "answerIndex": 1,
    },
    {
      "question": "Who developed Flutter?",
      "options": ["Apple", "Microsoft", "Google", "Meta"],
      "answerIndex": 2,
    },
    {
      "question": "Flutter uses which language?",
      "options": ["Java", "Kotlin", "Dart", "Python"],
      "answerIndex": 2,
    },
  ];

  void checkAnswer(int selectedIndex) {
    if (selectedIndex == questions[currentIndex]["answerIndex"]) {
      score++;
    }

    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      showResult();
    }
  }

  void showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Quiz Finished"),
        content: Text("Your Score: $score / ${questions.length}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                currentIndex = 0;
                score = 0;
              });
            },
            child: const Text("Restart"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var question = questions[currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text("Quiz App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(question["question"], style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ...List.generate(
              question["options"].length,
              (index) => ElevatedButton(
                onPressed: () => checkAnswer(index),
                child: Text(question["options"][index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
