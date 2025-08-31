import 'package:flutter/material.dart';
import 'package:flutter_application_1/varaction.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color.fromARGB(255, 39, 110, 176),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Text("General"),
            ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Varaction()),
                );
              },
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [Text("EGP"), Icon(Icons.arrow_forward_ios)],
              ),
              title: const Text("Account"),
            ),
            ListTile(
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [Text("ENG"), Icon(Icons.arrow_forward_ios)],
              ),
              title: const Text(" Langauge"),
            ),
            const Divider(),
            Text("payment"),
            ListTile(
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [Text("ENG"), Icon(Icons.arrow_forward_ios)],
              ),
              title: const Text(" Payment Currency "),
            ),

            ListTile(
              trailing: Icon(Icons.arrow_forward_ios),
              title: const Text(" Payment Methods "),
            ),
            const Divider(),
            Text("others"),
            ListTile(
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [Icon(Icons.arrow_forward_ios)],
              ),
              title: const Text(" Help & spport"),
            ),
            const Divider(),
            ListTile(
              title: const Text("privacy police"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),

            const Divider(),
            ListTile(
              title: const Text("About us"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        backgroundColor: const Color.fromARGB(255, 236, 220, 232),
        iconSize: 30,
        selectedFontSize: 20,
        selectedItemColor: const Color.fromARGB(255, 219, 27, 27),
        unselectedItemColor: const Color.fromARGB(255, 24, 108, 165),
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
