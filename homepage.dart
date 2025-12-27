import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_widgets/Model/usarapi.dart';
import 'package:http/http.dart' as http;

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<postapi> getPostList = [];

  Future<List<postapi>> getpostapi() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    var data = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data) {
        getPostList.add(postapi.fromJson(i));
      }

      return getPostList;
    } else {
      return getPostList;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,

        title: Text(
          'New post',

          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        actions: [Icon(Icons.post_add, color: Colors.white, weight: 10)],
      ),

      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: getpostapi(),

              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Center(child: Text('Loding'));
                } else {
                  return ListView.builder(
                    itemCount: getPostList.length,
                    itemBuilder: (context, index) {
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text(snapshot.data![index].id.toString()),
                          ),
                          title: Text(snapshot.data![index].title.toString()),

                          subtitle: Text(snapshot.data![index].body.toString()),

                          trailing: Text(
                            snapshot.data![index].userId.toString(),
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
