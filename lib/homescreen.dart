import 'dart:convert'; // gives us jsonDecode() to convert the JSON string into Dart Map/List
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // lets us make HTTP requests (GET, POST...)

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> users = []; // starts empty; will hold the list of user maps from the API.
                            // dynamic because each item is a Map with mixed value types

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('REST API Integration')),
      body: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 8), // empty 8px gap between tiles
        itemCount: users.length, // tells the list how many items to build (0 until data arrives)
        itemBuilder: (context, index) {
          final user = users[index]; // picks the one user (a Map) for the row currently being built
          final first = user['name']['first']; // 'name' is a nested Map, so go one level deeper to get first name
          final last = user['name']['last']; // last name sits next to 'first', not inside it
          final title = user['name']['title']; // Mr / Ms / Mrs etc.
          final image = user['picture']['large']; // URL of the profile picture (also nested inside 'picture')

          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(90), // large radius clips the square image into a circle
              child: Image.network(image), // downloads and shows the image from the URL
            ),
            title: Text('$title. $first $last'), // string interpolation: combines the three values into one line
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: getUsers), // tapping the button triggers the API call
    );
  }

  void getUsers() async { // async because the network call takes time and we use await inside
    print('called'); // debug check that the button press reached this function
    final url = 'https://randomuser.me/api/?results=5000'; // endpoint; results=5000 asks for 5000 users
    final uri = Uri.parse(url); // http.get needs a Uri object, not a plain String
    final response = await http.get(uri); // waits for the server to reply without freezing the UI
    final resp = jsonDecode(response.body); // converts the raw JSON text into a Dart Map

    setState(() {
      users = resp['results']; // the list of users lives under the 'results' key.
                               // setState tells Flutter to rebuild so the ListView shows the new data
    });
    print(users[0]); // prints the first user so you can inspect the JSON structure in the console
  }
}
