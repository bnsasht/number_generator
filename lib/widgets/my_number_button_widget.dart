import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyNumberButtonWidget extends StatelessWidget {
  final int number;
  final VoidCallback? onPressed;

  const MyNumberButtonWidget({
    super.key,
    required this.number,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          '$number',
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}