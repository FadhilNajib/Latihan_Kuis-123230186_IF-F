import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/models/movie_model.dart';
import 'package:latihan_kuis_a/screen/movie_screen.dart';

class MovieListPage extends StatefulWidget {
  const MovieListPage({super.key, required this.username});
  final String username;

  @override
  State<MovieListPage> createState() => _MovielListPageState();
}

class _MovielListPageState extends State<MovieListPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("welcome, ${widget.username} !" )),
      body: 
      const MovieScreen(),
    );
  }
}
