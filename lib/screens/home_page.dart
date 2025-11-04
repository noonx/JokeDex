import 'dart:async';
import 'package:flutter/material.dart';
import '../models/joke.dart';
import '../services/joke_storage_service.dart';
import 'quiz_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final JokeStorageService _storageService = JokeStorageService();
  List<Joke> jokes = [];
  bool isLoading = true;
  bool showFavoritesOnly = false;
  int consecutiveFavoriteClicks = 0; // Track consecutive clicks
  Timer? _resetTimer; // Timer to reset counter after inactivity

  @override
  void initState() {
    super.initState();
    _loadJokes();
  }

  @override
  void dispose() {
    _resetTimer?.cancel(); // Cancel timer when widget is disposed
    super.dispose();
  }

  Future<void> _loadJokes() async {
    final loadedJokes = await _storageService.loadJokes();
    setState(() {
      jokes = loadedJokes;
      isLoading = false;
    });
  }

  Future<void> _saveJokes() async {
    await _storageService.saveJokes(jokes);
  }

  void _addJoke(String question, String answer) {
    setState(() {
      jokes.add(Joke(question: question, answer: answer));
    });
    _saveJokes();
  }

  void _deleteJoke(int index) {
    setState(() {
      jokes.removeAt(index);
    });
    _saveJokes();
  }

  void _toggleFavorite(int index) {
    setState(() {
      jokes[index].isFavorite = !jokes[index].isFavorite;
    });
    _saveJokes();
  }

  void _showYadonImage() {
    int imageTapCount = 0; // Track taps on the image

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => Dialog(
          backgroundColor: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[900]
                      : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '야돈',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.orange[300]
                            : Colors.orange,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        setDialogState(() {
                          imageTapCount++;
                        });

                        if (imageTapCount == 10) {
                          Navigator.pop(context);
                          _showSecretPopup();
                        }
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/yadon.png',
                          width: 250,
                          height: 250,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 250,
                              height: 250,
                              decoration: BoxDecoration(
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.grey[800]
                                    : Colors.grey[300],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image_not_supported,
                                    size: 64,
                                    color: Theme.of(context).brightness == Brightness.dark
                                        ? Colors.grey[600]
                                        : Colors.grey,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Image not found',
                                    style: TextStyle(
                                      color: Theme.of(context).brightness == Brightness.dark
                                          ? Colors.grey[400]
                                          : Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).brightness == Brightness.dark
                            ? Colors.orange[700]
                            : Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      ),
                      child: const Text('야도'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSecretPopup() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey[900]
                    : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.purple,
                  width: 3,
                ),
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '당신은 야도란의 사이코키네시스에 당했다!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.purple[300]
                          : Colors.purple,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/images/yadon_2.jpg',
                      width: 250,
                      height: 250,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 250,
                          height: 250,
                          decoration: BoxDecoration(
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.grey[800]
                                : Colors.grey[300],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.image_not_supported,
                                size: 64,
                                color: Theme.of(context).brightness == Brightness.dark
                                    ? Colors.grey[600]
                                    : Colors.grey,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Image not found',
                                style: TextStyle(
                                  color: Theme.of(context).brightness == Brightness.dark
                                      ? Colors.grey[400]
                                      : Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).brightness == Brightness.dark
                          ? Colors.purple[700]
                          : Colors.purple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    ),
                    child: const Text('야도야도!!!!'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  double get averageAccuracy {
    final attemptedJokes = jokes.where((j) => j.totalAttempts > 0).toList();
    if (attemptedJokes.isEmpty) return 0.0;

    final totalAccuracy = attemptedJokes.map((j) => j.accuracy).reduce((a, b) => a + b);
    return totalAccuracy / attemptedJokes.length;
  }

  //a set method for updating the stats
  void _updateJokeStats(int index, bool isCorrect) {
    setState(() {
      jokes[index].totalAttempts++;
      if (isCorrect) {
        jokes[index].correctAttempts++;
      }
    });
    _saveJokes();
  }

  List<Joke> get displayedJokes {
    if (showFavoritesOnly) {
      return jokes.where((joke) => joke.isFavorite).toList();
    }
    return jokes;
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Theme.of(context).primaryColor,
          ),
        ),
      );
    }

    final jokesToDisplay = displayedJokes;
    final favoriteCount = jokes.where((j) => j.isFavorite).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('JokéDex', style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              showFavoritesOnly ? Icons.favorite : Icons.favorite_border,
              color: showFavoritesOnly ? Colors.red : Theme.of(context).iconTheme.color,
            ),
            onPressed: () {
              setState(() {
                showFavoritesOnly = !showFavoritesOnly;
                consecutiveFavoriteClicks++;

                // Cancel existing timer
                _resetTimer?.cancel();

                // Check if reached 10 consecutive clicks
                if (consecutiveFavoriteClicks == 10) {
                  _showYadonImage();
                  consecutiveFavoriteClicks = 0; // Reset counter
                } else {
                  // Set new timer to reset counter after 1 second of inactivity
                  _resetTimer = Timer(const Duration(seconds: 1), () {
                    setState(() {
                      consecutiveFavoriteClicks = 0;
                    });
                  });
                }
              });
            },
            tooltip: showFavoritesOnly ? 'View all' : 'View favorites only',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 130,
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[850]
                  : Colors.orange,
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard('Total Jokes', '${jokes.length}'),
                      _buildStatCard('Favorites', '$favoriteCount'),
                      _buildStatCard('Accuracy', '${averageAccuracy.toStringAsFixed(1)}%'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (showFavoritesOnly)
            Container(
              padding: const EdgeInsets.all(8),
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[800]
                  : Colors.orange[100],
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite, size: 16, color: Colors.red),
                  const SizedBox(width: 8),
                  Text(
                    'Only displaying favorites ($favoriteCount)',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          Expanded(
            child: jokesToDisplay.isEmpty
                ? Center(
              child: Text(
                showFavoritesOnly
                    ? 'No  favorite jokes\nUse the heart button to add'
                    : 'No jokes\nUse + button to add',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: jokesToDisplay.length,
              itemBuilder: (context, displayIndex) {
                final joke = jokesToDisplay[displayIndex];
                final actualIndex = jokes.indexOf(joke);

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).brightness == Brightness.dark
                          ? Colors.grey[700]
                          : Colors.orange[100],
                      child: Text(
                        '${displayIndex + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                    title: Text(
                      joke.question,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('Answer: ${joke.answer}'),
                        const SizedBox(height: 4),
                        Text(
                          'Accuracy: ${joke.accuracy.toStringAsFixed(1)}% (${joke.correctAttempts}/${joke.totalAttempts})',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            joke.isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: joke.isFavorite ? Colors.red : Colors.grey,
                          ),
                          onPressed: () => _toggleFavorite(actualIndex),
                          tooltip: joke.isFavorite ? 'Remove from favorites' : 'Add to favorites',
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _showDeleteDialog(actualIndex),
                          tooltip: 'Delete',
                        ),
                      ],
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (jokes.isNotEmpty)
            FloatingActionButton(
              heroTag: 'quiz',
              onPressed: () => _startQuiz(),
              backgroundColor: Colors.green,
              child: const Icon(Icons.quiz),
              tooltip: 'Start Quiz',
            ),
          const SizedBox(height: 16),
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => _showAddJokeDialog(),
            child: const Icon(Icons.add),
            tooltip: 'Add Joke',
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[800]
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showAddJokeDialog() {
    final questionController = TextEditingController();
    final answerController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        String? errorMessage;
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Add a new joke'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: questionController,
                    decoration: const InputDecoration(
                      labelText: 'Question',
                      hintText: 'Example: What is the end of October called?',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                    onChanged: (value) {
                      setState(() {
                        errorMessage = null;
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: answerController,
                    decoration: const InputDecoration(
                      labelText: 'Answer',
                      hintText: 'Example: Oct ober',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() {
                        errorMessage = null;
                      });
                    },
                  ),
                  if (errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red.shade700, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              errorMessage!,
                              style: TextStyle(
                                color: Colors.red.shade700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (questionController.text.isEmpty && answerController.text.isEmpty) {
                      setState(() {
                        errorMessage = 'Please enter both question and answer.';
                      });
                    } else if (questionController.text.isEmpty) {
                      setState(() {
                        errorMessage = 'Please enter the question.';
                      });
                    } else if (answerController.text.isEmpty) {
                      setState(() {
                        errorMessage = 'Please enter the answer.';
                      });
                    } else {
                      _addJoke(questionController.text, answerController.text);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Joke added!')),
                      );
                    }
                  },
                  child: const Text('Add'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Joke'),
        content: const Text('Are you sure? You cannot undo this action.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _deleteJoke(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Joke deleted')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _startQuiz() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizPage(
          jokes: jokes,
          onUpdateStats: _updateJokeStats,
        ),
      ),
    );
  }
}