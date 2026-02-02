import 'dart:math';

import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  final rng = Random();
  var currImage = 'assets/images/dice-1.png';
  var currImage2 = 'assets/images/dice-1.png';

  List<String> rollHistory = [];

  // roll dice function gets called
  // whenever the user pushes the Roll button
  void rollDice() {
    var r = rng.nextInt(6) + 1;
    var r2 = rng.nextInt(6) + 1; 

    //set state takes nothing and returns nothing
    setState(() {
      currImage = 'assets/images/dice-$r.png';
      currImage2 = 'assets/images/dice-$r2.png';

      rollHistory.insert(
        0, 
        'Rolled: $r, $r2',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      //mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(currImage2, width: 100),
            const SizedBox(width: 20),
            Image.asset(currImage, width: 100),
          ],
        ),

        const SizedBox(height: 12),
        
        ElevatedButton(
          onPressed: rollDice,
          child: const Text('Roll'),
        ),
        const SizedBox(height: 20),

        //history box 
        Container(
          height: 150, 
          width: 280, 
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListView.builder(
            itemCount: rollHistory.length,
            itemBuilder: (context, index){
              return Text(
                rollHistory[index],
                style: const TextStyle(fontSize: 16),
                );
            },
          ),
        ),
        const SizedBox(height: 8),

        TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.white,
            side: const BorderSide(color: Colors.white, width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          onPressed: (){
            setState(() {
              rollHistory.clear();
            });
          },
          child: const Text(
            'Clear History',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            )),)

      ],
    );
  }
}


