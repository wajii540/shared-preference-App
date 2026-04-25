import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counters = 0;

  void increment() {
    setState(() {
      counters++;
    });
  }

  Future<void> settingValue(int countervalue) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt("counter", countervalue);
  }

  Future<void> gettingvalue() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    final int counter = pref.getInt("counter") ?? 0;
    setState(() {
      counters = counter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counters',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => settingValue(counters),
              child: const Text("Save Value"),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: () => gettingvalue(),
              child: const Text("Get Value"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: increment,
        backgroundColor: Colors.green,
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
