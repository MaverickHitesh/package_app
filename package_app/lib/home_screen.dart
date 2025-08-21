import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? imageUrl;
  String? catImageUrl;

  @override
  void initState() {
    super.initState();
    fetchDogImage();
    fetchCatImage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Random Dog/Cat Image', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 10,),
            GestureDetector(
              onTap: () {
                setState(() {
                  imageUrl = null;
                });
                fetchDogImage();
              },
              child: Container(
                child: imageUrl == null
                    ? CircularProgressIndicator()
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          imageUrl!,
                          width: 300,
                          height: 300,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),
            SizedBox(height: 10,),
            GestureDetector(
              onTap: () {
                setState(() {
                  catImageUrl = null;
                });
                fetchCatImage();
              },
              child: Container(
                child: catImageUrl == null
                    ? CircularProgressIndicator()
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          catImageUrl!,
                          width: 300,
                          height: 300,
                          fit: BoxFit.cover,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> fetchDogImage() async {
    final response = await http.get(
      Uri.parse('https://dog.ceo/api/breeds/image/random'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        imageUrl = data['message'];
      });
    } else {
      // Handle error
      setState(() {
        imageUrl = null;
      });
    }
  }

  Future<void> fetchCatImage() async {
    final response = await http.get(
      Uri.parse(
        'https://api.thecatapi.com/v1/images/search',
      ), // Replace with actual URL
    );

    if (response.statusCode == 200) {
      final List<dynamic> dataList = jsonDecode(response.body);

      // Access the first object in the list
      if (dataList.isNotEmpty) {
        final data = dataList[0];
        setState(() {
          catImageUrl = data['url']; 
        });
      }
    } else {
      // Handle error
      setState(() {
        catImageUrl = null;
      });
    }
  }
}
