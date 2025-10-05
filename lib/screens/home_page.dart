import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchController = TextEditingController();

  getRecipes(String query) async {
    String url = " https://api.spoonacular.com/recipes/complexSearch?query=pasta&number=5&apiKey=126298d8ebef43338640ac1609e2a5fa";
    Response response = await get(Uri.parse(url));
    Map data = jsonDecode(response.body);
    print(data);
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getRecipes('chicken');
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.orange.shade200,
                  Colors.pink.shade200,
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(20, 50, 20, 0),
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: "Let's Cook Something!",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                      contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onSubmitted: (value) {
                      if (value.trim().isEmpty) {
                        debugPrint("Blank search");
                      } else {
                        getRecipes(searchController.text);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 150),
          Container(
            child: Column(
              children: [ Text("What do you want to cook?",
          style: TextStyle(fontSize: 40),
          ),
          Text("Let's find best recipes for you!"),],
            ),
          )
         
        ],
      ),
    );
  }
}
