import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/News/CatagoryScreen.dart';

class Smallscreen extends StatefulWidget {
  const Smallscreen({super.key});

  @override
  State<Smallscreen> createState() => _SmallscreenState();
}

class _SmallscreenState extends State<Smallscreen> {
  final List<Map<String, String>> categories = [
    {
      "title": "General",
      "image":
          "https://library.ceu.edu/wp-content/uploads/news-2444778_960_720.jpg",
    },
    {
      "title": "Sports",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAYFvuGqFyajl6uCxkHn9W96JqRevDgBuKmw&s",
    },
    {
      "title": "Business",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTxGJ-iL3ELLqlEIkYAhrIb6ZGOfHAj_JrY2ROADM2WiGt3G-liQfgW0b8&s",
    },
    {
      "title": "Technology",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSChHpUA_WLG38-T882rGiQvyxaTJKD2UQpqLNiBJP-sfkG8nlWZt8tgPk&s",
    },
    {
      "title": "Entertainment",
      "image":
          "https://static.vecteezy.com/system/resources/thumbnails/042/624/039/small_2x/entertainment-news-lighting-inscription-graphic-presentation-with-a-dynamic-neon-frame-of-pink-and-blue-colors-on-black-background-entertainment-concept-video.jpg",
    },
    {
      "title": "Health",
      "image":
          "https://www.shutterstock.com/image-photo/doctor-utilizing-advanced-digital-tablet-260nw-2481904799.jpg",
    },
  ];

  final Dio dio = Dio();
  List newslist = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    String url =
        "https://newsapi.org/v2/everything?q=General&apiKey=3d093c9027b542b0a5ca92a19fc070f7";

    try {
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        setState(() {
          newslist = response.data["articles"];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisExtent: 150,
                    ),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Catagoryscreen(
                                s: categories[index]["title"]!,
                              ),
                            ),
                          );
                        },
                        child: Card(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    categories[index]["image"]!,
                                    fit: BoxFit.fill,
                                    errorBuilder:
                                        (context, error, stackTrace) => Icon(
                                          Icons.image_not_supported,
                                          size: 30,
                                        ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text("${categories[index]["title"]}"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Divider(),

                Expanded(
                  child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemCount: newslist.length,
                    itemBuilder: (context, index) {
                      final article = newslist[index];
                      return Card(
                        margin: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        elevation: 2,
                        child: ListTile(
                          contentPadding: EdgeInsets.all(10),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              article["urlToImage"] ??
                                  "https://via.placeholder.com/150",
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                          title: Text(
                            article["title"] ?? "No title",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          subtitle: Text(
                            article["description"] ?? "No description",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
