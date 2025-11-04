class Joke {
  String question;
  String answer;
  int totalAttempts;
  int correctAttempts;
  bool isFavorite;

  Joke({
    required this.question,
    required this.answer,
    this.totalAttempts = 0,
    this.correctAttempts = 0,
    this.isFavorite = false,
  });

  double get accuracy {
    if (totalAttempts == 0) return 0.0;
    return (correctAttempts / totalAttempts) * 100;
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'answer': answer,
      'totalAttempts': totalAttempts,
      'correctAttempts': correctAttempts,
      'isFavorite': isFavorite,
    };
  }

  factory Joke.fromJson(Map<String, dynamic> json) {
    return Joke(
      question: json['question'],
      answer: json['answer'],
      totalAttempts: json['totalAttempts'] ?? 0,
      correctAttempts: json['correctAttempts'] ?? 0,
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}