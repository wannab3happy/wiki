import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart';
import 'summary.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(child: Text('Loading...')),
        appBar: AppBar(
          title: Align(
            alignment: Alignment.centerLeft,
            child: Text("Wikipedia"),
          ),
        ),
      ),
    );
  }
}

class ArticleModel {
  Future<Summary> getRandomPageSummary() async {
    final uri = Uri.https(
      "enwikipedia.org",
      "/api/rest_vl/page/random/summary",
    );

    final response = await get(uri);

    if (response.statusCode != 200) {
      throw const HttpException("Failed to recieve page summary");
    }
    return Summary.fromJson(jsonDecode(response.body) as Map<String, Object>);
  }
}
