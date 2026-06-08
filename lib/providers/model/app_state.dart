import 'package:english_words/english_words.dart';

class AppState {
  final WordPair current;
  final List<WordPair> favorites;

  const AppState({required this.current, required this.favorites});

  AppState copyWith({WordPair? current, List<WordPair>? favorites}) {
    return AppState(
      current: current ?? this.current,
      favorites: favorites ?? this.favorites,
    );
  }
}
