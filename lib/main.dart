import 'package:flutter/material.dart';
import 'package:flutter_application_1/News/small%20screen.dart';
import 'package:flutter_application_1/chooseArtistspage.dart';
import "counterscreen.dart";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Smallscreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(117, 58, 56, 56),
      // appBar: AppBar(backgroundColor: Colors.lightBlue, title: Text("Marwa")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              "assets/62f89d2841a5b387f732b045dba233c2.jpg",
              width: 200,
            ),
            Text(
              "Hallo Iam",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            Text("Marwa", style: TextStyle(fontSize: 30, color: Colors.white)),
            Text(
              "Grapic Design && Flutter Developer ",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 13,
                ),
              ),
              onPressed: () {},
              child: const Text("Hire Me"),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.person, color: Colors.green, size: 35),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChooseArtistsPage(),
                      ),
                    );
                  },
                ),
                Icon(Icons.person_outline, size: 40, color: Colors.orange),

                Icon(Icons.logout, size: 40, color: Colors.red),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CounterScreen(),
                      ),
                    );
                  },

                  child: const Icon(
                    Icons.settings,
                    size: 40,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
