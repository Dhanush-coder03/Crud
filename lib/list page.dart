import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // ✅ Step 2a
import 'package:google_sigin/imagepicker.dart';
import 'package:google_sigin/notes.dart';
import 'package:google_sigin/share.dart';
import 'package:google_sigin/splash.dart';
import 'package:google_sigin/videomaker.dart';

class Pages extends StatefulWidget {
  const Pages({super.key});

  @override
  State<Pages> createState() => _PagesState();
}

class _PagesState extends State<Pages> {
  int _index1 = 0;

  final pages = [
    share(),
    picker(),
    video(),
  ];

  final User? user = FirebaseAuth.instance.currentUser; // ✅ Step 2b

  void tap(index) {
    setState(() {
      _index1 = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text(user != null ? 'Welcome: ${user!.email}' : 'Not Logged In'),
      ),
      body: pages[_index1],
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.notes), label: "Notes"),
          BottomNavigationBarItem(icon: Icon(Icons.image), label: "Image"),
          BottomNavigationBarItem(icon: Icon(Icons.video_call_sharp), label: "Video"),
        ],
        currentIndex: _index1,
        onTap: tap,
      ),
    );
  }
}
