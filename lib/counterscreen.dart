import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int value = 0;
  int available = 16;

  void _increment() {
    setState(() {
      if (value < available) value++;
    });
  }

  void _decrement() {
    setState(() {
      if (value > 0) value--;
    });
  }

  void _reset() {
    setState(() {
      value = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(110, 111, 172, 241),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  onPressed: () {},
                  color: const Color.fromARGB(179, 125, 195, 228),
                ),
                IconButton(
                  icon: const Icon(Icons.settings),
                  onPressed: () {},
                  color: const Color.fromARGB(179, 125, 195, 228),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _reset,
                  color: const Color.fromARGB(179, 125, 195, 228),
                ),
              ],
            ),
            const Spacer(),

            Text(
              '$value',
              style: const TextStyle(
                fontSize: 150,
                color: Colors.white70,
                fontWeight: FontWeight.w300,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  iconSize: 40,
                  onPressed: _decrement,
                  icon: const Icon(Icons.remove_circle_outline),
                  color: Colors.white,
                ),
                Column(
                  children: [
                    Text(
                      '$available',
                      style: const TextStyle(color: Colors.white, fontSize: 24),
                    ),
                    const Text(
                      'AVAILABLE',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
                IconButton(
                  iconSize: 40,
                  onPressed: _increment,
                  icon: const Icon(Icons.add_circle_outline),
                  color: Colors.white,
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
