import 'package:flutter/material.dart';
import 'package:week2_task/counter.dart';
import 'package:week2_task/task.dart';

class Screens extends StatelessWidget {
  const Screens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Counter()),
              ),
              child: const Text("Go to Counter Screen"),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Task()),
              ),
              child: const Text("Go to Task Screen"),
            ),
          ],
        ),
      ),
    );
  }
}
