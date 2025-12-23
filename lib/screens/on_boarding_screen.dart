import 'package:flutter/material.dart';
import 'package:lesson16_flutter/main.dart';

class onBoarding extends StatelessWidget {
  const onBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("HELLO USER!"),
            TextButton(onPressed: () {
             sharedStorage.setBool("isOnBoardingShow", true);
              Navigator.pushReplacementNamed(context, "/home");
            }, child: Text("Next screen"))
          ],
        ),
      ),
    );
  }
}