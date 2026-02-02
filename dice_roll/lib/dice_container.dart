import 'package:dice_roll/diceroller.dart';
import 'package:flutter/material.dart';

class DiceContainer extends StatelessWidget {
  const DiceContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pink, Colors.orange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const SizedBox(height: 40),

          //dice area 
          const DiceRoller(),

          const SizedBox(height: 30),

          
        ],


      ),

    );
  }
}

