import 'package:flutter/material.dart';
import 'package:google_sigin/list%20page.dart';
import 'package:google_sigin/share.dart';

class result extends StatefulWidget {
  String next;
  result({super.key, required this.next});

  @override
  State<result> createState() => _resultState();
}

class _resultState extends State<result> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Details"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 130,
            width: 400,
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
              borderRadius: BorderRadius.circular(30),
            ),
            child: SingleChildScrollView(
              child: Text(
                widget.next,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (builder) => Pages()),
              );
            },
            child: Text("Back"),
          )
        ],
      ),
    );
  }
}
