import 'dart:math';

class NumberGameModel {
  int first = 0;
  int second = 0;
  int correct = 0;
  int incorrect = 0;

  final int totalRounds = 10;
  final Random _random = Random();

  // Picks a random number from 1 to 100
  int generate() {
    return _random.nextInt(100) + 1;
  }

  // Gives both buttons a new number, and they should never be the same
  void generateNumbers() {
    first = generate();
    second = generate();

    // If both came out equal, keep trying until the second one is different
    while (second == first) {
      second = generate();
    }
  }

  // Whichever of the two is bigger is the right answer
  int greaterNumber() => first > second ? first : second;

  // Compares what the user tapped with the bigger number and updates the score
  bool checkAnswer(int picked) {
    if (picked == greaterNumber()) {
      correct++;
      return true;
    } else {
      incorrect++;
      return false;
    }
  }

  int get roundsPlayed => correct + incorrect;

  // Game ends once the user has played all 10 rounds
  bool get isGameOver => roundsPlayed >= totalRounds;

  // More right answers than wrong means the user wins
  bool get isWinner => correct > incorrect;

  // Same number of right and wrong answers is a tie
  bool get isTie => correct == incorrect;

  // Clears the score and starts over with fresh numbers
  void reset() {
    correct = 0;
    incorrect = 0;
    generateNumbers();
  }
}