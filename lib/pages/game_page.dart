import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/models/number_game_model.dart';
import 'package:number_generator/widgets/my_number_button_widget.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final NumberGameModel numberGameModel = NumberGameModel();

  final gap = SizedBox(height: 8);

  @override
  void initState() {
    super.initState();
    // Numbers should already be on the buttons when the app opens
    numberGameModel.generateNumbers();
  }

  // Runs when the user taps one of the two number buttons
  void onNumberTap(int picked) {
    setState(() {
      numberGameModel.checkAnswer(picked);

      // No need for new numbers once the 10 rounds are done
      if (!numberGameModel.isGameOver) {
        numberGameModel.generateNumbers();
      }
    });
  }

  void onPlayAgain() {
    setState(() {
      numberGameModel.reset();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        title: Text("Number Generator"),
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              "Tap the bigger number",
              style: TextStyle(fontSize: 18),
            ),

            gap,

            Text(
              numberGameModel.isGameOver
                  ? "Game Over"
                  : "Round ${numberGameModel.roundsPlayed + 1} / ${numberGameModel.totalRounds}",
            ),

            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  MyNumberButtonWidget(
                    number: numberGameModel.first,
                    // Buttons get disabled after the last round
                    onPressed: numberGameModel.isGameOver
                        ? null
                        : () => onNumberTap(numberGameModel.first),
                  ),

                  MyNumberButtonWidget(
                    number: numberGameModel.second,
                    onPressed: numberGameModel.isGameOver
                        ? null
                        : () => onNumberTap(numberGameModel.second),
                  ),
                ],
              ),
            ),

            Text(
              "Result",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            gap,

            Text(
              "Correct : ${numberGameModel.correct}",
              style: TextStyle(fontSize: 18),
            ),

            gap,

            Text(
              "Incorrect : ${numberGameModel.incorrect}",
              style: TextStyle(fontSize: 18),
            ),

            gap,

            // Win, lose or tie message only shows after the 10th round
            if (numberGameModel.isGameOver) ...[
              Text(
                // Tie is checked first, otherwise 5-5 would fall into "lost"
                numberGameModel.isTie
                    ? "It's a Tie!"
                    : (numberGameModel.isWinner ? "You Won!" : "You Lost!"),
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: numberGameModel.isTie
                      ? Colors.orange[800]
                      : (numberGameModel.isWinner
                          ? Colors.green[800]
                          : Colors.red[800]),
                ),
              ),

              gap,

              ElevatedButton(
                onPressed: () => onPlayAgain(),
                child: Text("Play Again"),
              ),
            ] else
              SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}