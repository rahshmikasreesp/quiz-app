
import 'package:flutter/material.dart';

class Question {
  final String text;
  final List<String> options;
  final int answerIndex;

  const Question(this.text, this.options, this.answerIndex);
}

const List<Question> questions = [
  Question('Which language does Flutter use?',
      ['Java', 'Dart', 'Python', 'C++'], 1),
  Question('Who developed Flutter?',
      ['Google', 'Microsoft', 'Apple', 'Amazon'], 0),
  Question('What is the full form of CPU?',
      ['Central Processing Unit', 'Computer Power Unit',
       'Central Program Utility', 'Control Processing Unit'], 0),
  Question('Which of these is a database?',
      ['HTML', 'CSS', 'MySQL', 'Flutter'], 2),
  Question('Which widget is used for a button in Flutter?',
      ['Text', 'ElevatedButton', 'Container', 'Column'], 1),
  Question('What does AI stand for?',
      ['Automatic Internet', 'Artificial Intelligence',
       'Advanced Information', 'Applied Interface'], 1),
  Question('Which one is an operating system?',
      ['Windows', 'Google', 'Python', 'HTML'], 0),
  Question('Which symbol is used for comments in Dart?',
      ['//', '**', '##', '<!--'], 0),
  Question('What does RAM stand for?',
      ['Read Access Memory', 'Random Access Memory',
       'Run Active Memory', 'Real Application Memory'], 1),
  Question('Which company developed Android?',
      ['Apple', 'Google', 'IBM', 'Intel'], 1),
];

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  int score = 0;
  int? selected;

  void choose(int i) {
    if (selected != null) return;

    setState(() {
      selected = i;
      if (i == questions[index].answerIndex) {
        score++;
      }
    });
  }

  void next() {
    setState(() {
      index++;
      selected = null;
    });
  }

  void restart() {
    setState(() {
      index = 0;
      score = 0;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (index >= questions.length) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Results')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events,
                  size: 90, color: Colors.amber),
              const SizedBox(height: 20),
              const Text('Quiz Completed!',
                  style: TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              Text('Your Score: $score / ${questions.length}',
                  style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 20),
              Text(
                score >= 8
                    ? 'Excellent Performance!'
                    : score >= 5
                        ? 'Good Job!'
                        : 'Keep Practising!',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: restart,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
            ],
          ),
        ),
      );
    }

    final q = questions[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz App'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Question ${index + 1} of ${questions.length}',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(
              value: (index + 1) / questions.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 30),
            Text(
              q.text,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            ...List.generate(q.options.length, (i) {
              Color? tileColor;

              if (selected != null) {
                if (i == q.answerIndex) {
                  tileColor = Colors.green.shade100;
                } else if (i == selected) {
                  tileColor = Colors.red.shade100;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tileColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.centerLeft,
                  ),
                  onPressed:
                      selected == null ? () => choose(i) : null,
                  child: Text(q.options[i]),
                ),
              );
            }),
            if (selected != null) ...[
              Text(
                selected == q.answerIndex
                    ? 'Correct Answer!'
                    : 'Wrong Answer! Try the next question.',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: selected == q.answerIndex
                      ? Colors.green
                      : Colors.red,
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: next,
                child: Text(index == questions.length - 1
                    ? 'Show Results'
                    : 'Next Question'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
