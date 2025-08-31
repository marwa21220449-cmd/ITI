import 'package:flutter/material.dart';

class Varaction extends StatelessWidget {
  const Varaction({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 70),
          Row(
            children: [
              Container(
                margin: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 151, 144, 144),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.person,
                    color: const Color.fromARGB(255, 218, 3, 3),
                    size: 35,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              Column(
                children: [
                  Text(
                    "ID::  2312004",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 17, 17, 17),
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    "Marwa mahmoud",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 5, 5, 5),
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  Text(
                    "Varified",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 3, 48, 70),
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      backgroundColor: const Color.fromARGB(255, 177, 195, 223),
                    ),
                  ),
                ],
              ),
              Spacer(),
              IconButton(icon: Icon(Icons.edit, size: 35), onPressed: () {}),
            ],
          ),
          SizedBox(height: 50),
          ListTile(
            title: Text(
              "Varifictions",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            trailing: Icon(Icons.arrow_forward),
            leading: Icon(Icons.verified),
          ),
          SizedBox(height: 20),
          ListTile(
            title: Text(
              "Security",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            leading: Icon(Icons.security),
            trailing: Icon(Icons.arrow_forward),
          ),
          SizedBox(height: 20),
          ListTile(
            title: Text(
              "Settings",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            leading: Icon(Icons.settings),
            trailing: Icon(Icons.arrow_forward),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        backgroundColor: const Color.fromARGB(255, 236, 220, 232),
        iconSize: 30,
        selectedFontSize: 20,
        selectedItemColor: const Color.fromARGB(255, 219, 27, 27),
        unselectedItemColor: const Color.fromARGB(255, 4, 15, 173),
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'Market',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Trades',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Wallet',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
