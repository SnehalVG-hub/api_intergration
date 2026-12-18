import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> users = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('REST API Integration')),
      body: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(height: 8),
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          final first = user['name']['first'];
          final last = user['name']['last'];
          final title = user['name']['title'];
          final image = user['picture']['large'];

          return ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(90),
              child: Image.network(image),
            ),
            title: Text('$title. $first $last'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: getUsers),
    );
  }

  void getUsers() async {
    print('called');
    final url = 'https://randomuser.me/api/?results=5000';
    final uri = Uri.parse(url);
    final response = await http.get(uri);
    final resp = jsonDecode(response.body);

    setState(() {
      users = resp['results'];
    });
    print(users[0]);
  }
}
