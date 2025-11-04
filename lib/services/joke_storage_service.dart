import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/joke.dart';

class JokeStorageService {
  static const String _jokesKey = 'jokes';

  Future<List<Joke>> loadJokes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jokesJson = prefs.getString(_jokesKey);

    if (jokesJson != null) {
      final List<dynamic> decoded = json.decode(jokesJson);
      return decoded.map((item) => Joke.fromJson(item)).toList();
    } else {
      return [
        Joke(question: "왕이 넘어지면?", answer: "킹콩"),
        Joke(question: "What do you call a sad berry?", answer: "Blueberry"),
        Joke(question: "눈이 좋은 사슴은?", answer: "굿아이디어"),
      ];
    }
  }

  Future<void> saveJokes(List<Joke> jokes) async {
    final prefs = await SharedPreferences.getInstance();
    final String jokesJson = json.encode(
      jokes.map((joke) => joke.toJson()).toList(),
    );
    await prefs.setString(_jokesKey, jokesJson);
  }
}