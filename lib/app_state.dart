import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _userName = '';
  String get userName => _userName;
  set userName(String value) {
    _userName = value;
  }

  int _totalScore = 0;
  int get totalScore => _totalScore;
  set totalScore(int value) {
    _totalScore = value;
  }

  int _easyStars = 0;
  int get easyStars => _easyStars;
  set easyStars(int value) {
    _easyStars = value;
  }

  int _mediumStars = 0;
  int get mediumStars => _mediumStars;
  set mediumStars(int value) {
    _mediumStars = value;
  }

  int _hardStars = 0;
  int get hardStars => _hardStars;
  set hardStars(int value) {
    _hardStars = value;
  }

  List<String> _solvedProblemIds = [];
  List<String> get solvedProblemIds => _solvedProblemIds;
  set solvedProblemIds(List<String> value) {
    _solvedProblemIds = value;
  }

  void addToSolvedProblemIds(String value) {
    solvedProblemIds.add(value);
  }

  void removeFromSolvedProblemIds(String value) {
    solvedProblemIds.remove(value);
  }

  void removeAtIndexFromSolvedProblemIds(int index) {
    solvedProblemIds.removeAt(index);
  }

  void updateSolvedProblemIdsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    solvedProblemIds[index] = updateFn(_solvedProblemIds[index]);
  }

  void insertAtIndexInSolvedProblemIds(int index, String value) {
    solvedProblemIds.insert(index, value);
  }
}
