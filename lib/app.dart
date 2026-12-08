import 'package:material_ui/material_ui.dart';
import 'package:number_generator/pages/game_page.dart';

class NumberGenerator extends StatelessWidget {
  const NumberGenerator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GamePage(),
    );
  }
}