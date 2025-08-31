import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class Catagoryscreen extends StatefulWidget {
  String s;
  Catagoryscreen({super.key, required this.s});

  @override
  State<Catagoryscreen> createState() => _CatagoryscreenState();
}

class _CatagoryscreenState extends State<Catagoryscreen> {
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
      appBar: AppBar(title: Text(widget.s.toString())),
      body: Expanded(
        child: ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: newslist.length,
          itemBuilder: (context, index) {
            final article = newslist[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              elevation: 2,
              child: ListTile(
                contentPadding: EdgeInsets.all(10),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    article["urlToImage"] ?? "https://via.placeholder.com/150",
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.broken_image, size: 50),
                  ),
                ),
                title: Text(
                  article["title"] ?? "No title",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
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
    );
  }
}
