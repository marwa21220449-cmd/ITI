import 'package:flutter/material.dart';

class ChooseArtistsPage extends StatefulWidget {
  @override
  _ChooseArtistsPageState createState() => _ChooseArtistsPageState();
}

class _ChooseArtistsPageState extends State<ChooseArtistsPage> {
  final List<Map<String, String>> artists = [
    {
      "name": "Adham seliman",
      "image": "assets/artworks-000381762801-m23cvq-t500x500.jpg",
    },
    {"name": "Tamer Ashour", "image": "assets/download.jpeg"},
    {"name": "Asala", "image": "assets/download (1).jpeg"},
    {"name": "Tamer Hosny", "image": "assets/download (8).jpeg"},
    {"name": "Muslim", "image": "assets/FB_IMG_1654027591432.jpeg"},
    {"name": "Alshami", "image": "assets/download (7).jpeg"},
    {"name": "Adham nablsy", "image": "assets/download (6).jpeg"},
    {"name": "Çağan Şengül", "image": "assets/download (5).jpeg"},
    {"name": " Sherine ", "image": "assets/download (2).jpeg"},
  ];

  final List<String> selected = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Choose 3 More Artist You Like!",
              style: TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Select A Few More Of Your Favorite Artists To\nPersonalize Your Music Experience!",
              style: TextStyle(fontSize: 14, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search For Your Favourite Music",
                  hintStyle: TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.search, color: Colors.white54),
                ),
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                ),
                itemCount: artists.length,
                itemBuilder: (context, index) {
                  final artist = artists[index];
                  final isSelected = selected.contains(artist["name"]);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          selected.remove(artist["name"]);
                        } else {
                          if (selected.length < 3) {
                            selected.add(artist["name"]!);
                          }
                        }
                      });
                    },
                    child: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundImage: AssetImage(artist["image"]!),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              artist["name"]!,
                              style: TextStyle(color: Colors.white),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                        if (isSelected)
                          Positioned(
                            top: 0,
                            right: 0,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: Colors.red,
                              child: Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: selected.length == 3
                    ? () {
                        print("Selected: $selected");
                      }
                    : null,
                child: Text(
                  "Next",
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
