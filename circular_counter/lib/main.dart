import 'package:flutter/material.dart';

void main() {
  runApp(CircularCounterApp());
}

class CircularCounterApp extends StatelessWidget {
  const CircularCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CounterPage());
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  void incrementCounter() {
    setState(() {
      if (counter == 10) {
        counter = 0;
      } else {
        counter++;
      }
    });
  }

  void decrementCounter() {
    setState(() {
      if (counter == 0) {
        counter = 10;
      } else
        (counter--);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 140,
              height: 150,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color.fromARGB(255, 4, 29, 169),
              ),
              child: Text(
                '$counter',
                style: TextStyle(fontSize: 70, color: Colors.white),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => incrementCounter(),

              child: Text('Increment'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                decrementCounter();
              },
              child: Text('Decrement'),
            ),
          ],
        ),
      ),
    );
  }
}
