import 'package:dice_roll/dice_container.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[200], //50-900
          centerTitle: true,
          title: const Text('Dice Roller'),
        ),

        body: const DiceContainer(),
      ),
    ),
  );
}
