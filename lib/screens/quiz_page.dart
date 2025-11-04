import 'package:flutter/material.dart';
import 'dart:math';
import '../models/joke.dart';
import 'package:flutter/services.dart';

class QuizPage extends StatefulWidget {
  final List<Joke> jokes;
  final Function(int, bool) onUpdateStats;

  const QuizPage({
    Key? key,
    required this.jokes,
    required this.onUpdateStats,
  }) : super(key: key);

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late List<int> quizOrder;
  int currentIndex = 0;
  final TextEditingController answerController = TextEditingController();
  bool showResult = false;
  bool isCorrect = false;
  int correctCount = 0;

  @override
  void initState() {
    super.initState();
    quizOrder = List.generate(widget.jokes.length, (index) => index);
    quizOrder.shuffle(Random());
    answerController.addListener(() {
      setState(() {});
    });
  }

  void _submitAnswer() {
    final currentJokeIndex = quizOrder[currentIndex];
    final correctAnswer = widget.jokes[currentJokeIndex].answer.trim().toLowerCase();
    final userAnswer = answerController.text.trim().toLowerCase();

    setState(() {
      isCorrect = (correctAnswer == userAnswer);
      showResult = true;
      if (isCorrect) {
        correctCount++;
        // Add haptic feedback for correct answer
        HapticFeedback.heavyImpact();
      }
    });

    widget.onUpdateStats(currentJokeIndex, isCorrect);
  }

  void _nextQuestion() {
    if (currentIndex < quizOrder.length - 1) {
      setState(() {
        currentIndex++;
        answerController.clear();
        showResult = false;
      });
    } else {
      _showFinalScore();
    }
  }

  void _showFinalScore() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              correctCount == quizOrder.length ? Icons.emoji_events : Icons.celebration,
              size: 64,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              '$correctCount/${quizOrder.length} Correct',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Accuracy: ${((correctCount / quizOrder.length) * 100).toStringAsFixed(1)}%',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentJokeIndex = quizOrder[currentIndex];
    final currentJoke = widget.jokes[currentJokeIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${currentIndex + 1}/${quizOrder.length}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (currentIndex + 1) / quizOrder.length,
              backgroundColor: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[800]
                  : Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).brightness == Brightness.dark
                    ? Colors.orange[800]!
                    : Colors.orange,
              ),
            ),
            const SizedBox(height: 32),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.quiz,
                      size: 48,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Theme.of(context).primaryColor,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      currentJoke.question,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: 'Enter your answer',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit),
              ),
              enabled: !showResult,
              onSubmitted: (_) => !showResult ? _submitAnswer() : null,
            ),
            const SizedBox(height: 16),
            if (!showResult)
              ElevatedButton(
                onPressed: answerController.text.isEmpty ? null : _submitAnswer,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: answerController.text.isEmpty
                      ? null
                      : (Theme.of(context).brightness == Brightness.dark
                      ? Colors.orange[800]
                      : Colors.orange),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Submit', style: TextStyle(fontSize: 16)),
              )
            else
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isCorrect
                          ? (Theme.of(context).brightness == Brightness.dark
                          ? Colors.green[900]
                          : Colors.green[50])
                          : (Theme.of(context).brightness == Brightness.dark
                          ? Colors.red[900]?.withOpacity(0.3)
                          : Colors.red[50]),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isCorrect ? Colors.green : Colors.red,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          isCorrect ? Icons.check_circle : Icons.cancel,
                          color: isCorrect ? Colors.green : Colors.red,
                          size: 48,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isCorrect ? 'Correct!' : 'Wrong',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: isCorrect ? Colors.green : Colors.red,
                          ),
                        ),
                        if (!isCorrect) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Answer: ${currentJoke.answer}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Theme.of(context).brightness == Brightness.dark
                                  ? Colors.red[300]
                                  : Colors.red[900],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _nextQuestion,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                      backgroundColor: Theme.of(context).brightness == Brightness.dark
                          ? Colors.orange[700]
                          : Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      currentIndex < quizOrder.length - 1 ? 'Next Quiz' : 'View Results',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 24),
            Text(
              'Current Score: $correctCount/${currentIndex + (showResult ? 1 : 0)}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[300]
                    : Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }
}