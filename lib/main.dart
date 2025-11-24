import 'package:flutter/material.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Quiz Game',
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({Key? key}) : super(key: key);

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final TextEditingController _nameController = TextEditingController();

  final List<String> questions = [
    'What is Flutter?',
    'Which language is used in Flutter?',
    'Which widget is used for layout?',
  ];

  final List<List<String>> options = [
    ['A mobile SDK', 'A game engine', 'A web browser'],
    ['Java', 'Dart', 'Python'],
    ['TextField', 'Column', 'Checkbox'],
  ];

  final List<int> correctAnswers = [0, 1, 1];
  List<int> selectedAnswers = [-1, -1, -1];

  int score = 0;
  bool submitted = false;

  void checkAnswers() {
    int tempScore = 0;
    for (int i = 0; i < correctAnswers.length; i++) {
      if (selectedAnswers[i] == correctAnswers[i]) tempScore++;
    }
    setState(() {
      score = tempScore;
      submitted = true;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mini Quiz Game'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Player name input
              SizedBox(
                width: 300,
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                      border: OutlineInputBorder(), hintText: 'Enter your name'),
                ),
              ),
              const SizedBox(height: 20),

              // Quiz questions
              for (int i = 0; i < questions.length; i++)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Q${i + 1}: ${questions[i]}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    for (int j = 0; j < options[i].length; j++)
                      RadioListTile<int>(
                        title: Text(options[i][j]),
                        value: j,
                        groupValue: selectedAnswers[i],
                        onChanged: (val) {
                          setState(() {
                            selectedAnswers[i] = val!;
                          });
                        },
                      ),
                    const SizedBox(height: 10),
                  ],
                ),

              // Submit button
              ElevatedButton(
                onPressed: checkAnswers,
                child: const Text('Submit', style: TextStyle(fontSize: 20)),
              ),
              const SizedBox(height: 20),

              // Score and feedback
              if (submitted) ...[
                Text(
                  '${_nameController.text}, your score is $score/${questions.length}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Image.asset(
                  score == questions.length
                      ? 'assets/image1.png'
                      : 'assets/image2.png',
                  width: 200,
                  height: 200,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

