import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class video extends StatefulWidget {
  const video({super.key});

  @override
  State<video> createState() => _videoState();
}

class _videoState extends State<video> {
  late FlickManager flickManager;
  bool showLanguages = false;
  String selectedLang = "Tamil";

  @override
  void initState() {
    super.initState();
    flickManager = FlickManager(
      videoPlayerController: VideoPlayerController.network(
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
      ),
    );
  }

  @override
  void dispose() {
    flickManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.black,
          child: NestedScrollView(
            headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  automaticallyImplyLeading: true,
                  snap: false,
                  pinned: true,
                  floating: true,
                  backgroundColor: Colors.blueGrey,
                  leading: Icon(Icons.arrow_back),
                  expandedHeight: 250,
                  flexibleSpace: FlexibleSpaceBar(
                    centerTitle: true,
                    background: Stack(
                      children: [
                        FlickVideoPlayer(flickManager: flickManager),
                        Positioned(
                          bottom: 12,
                          left: 12,
                          child: showLanguages
                              ? Row(
                            children: [
                              langButton("Tamil"),
                              langButton("Hindi"),
                              langButton("English"),
                              langButton("Malayalam"),
                            ],
                          )
                              : GestureDetector(
                            onTap: () {
                              setState(() {
                                showLanguages = true;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    selectedLang,
                                    style: TextStyle(color: Colors.white, fontSize: 13),
                                  ),
                                  Icon(Icons.keyboard_arrow_down,
                                      color: Colors.white, size: 18),
                                ],
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ];
            },
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 8),
                  Text(
                    'SARZAMEEN',
                    style: GoogleFonts.blackOpsOne(
                      textStyle: TextStyle(
                        fontSize: 40,
                        color: Colors.grey[300],
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  Text(
                    "New Release",
                    style: TextStyle(color: Colors.blueAccent, fontSize: 15),
                  ),
                  SizedBox(height: 7),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        SizedBox(width: 30),
                        Text("2025", style: TextStyle(color: Colors.white38, fontSize: 14)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Container(
                          height: 15,
                          width: 65,
                          color: Colors.white12,
                          child: Center(
                            child: Text(" U/A 13+",
                                style: TextStyle(color: Colors.white38, fontSize: 12)),
                          ),
                        ),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("2h 17m", style: TextStyle(color: Colors.white38, fontSize: 14)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("5 Languages", style: TextStyle(color: Colors.white38, fontSize: 14)),
                      ],
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 360,
                    decoration: BoxDecoration(
                      color: Colors.grey[350],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 120),
                        Icon(Icons.play_arrow, size: 30),
                        Text("Watch Now",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18))
                      ],
                    ),
                  ),
                  SizedBox(height: 9),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Text("Family", style: TextStyle(color: Colors.white, fontSize: 13)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("Drama", style: TextStyle(color: Colors.white, fontSize: 13)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("Thriller", style: TextStyle(color: Colors.white, fontSize: 13)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("War", style: TextStyle(color: Colors.white, fontSize: 13)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("Patriotism", style: TextStyle(color: Colors.white, fontSize: 13)),
                        Text("  |  ", style: TextStyle(color: Colors.white38, fontSize: 15)),
                        Text("Military", style: TextStyle(color: Colors.white, fontSize: 13)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "A father who refused to bow down to threats, a son who was given up for the nation, a family that was torn apart by the secrets and deeds of the past.",
                      style: TextStyle(color: Colors.white30),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        SizedBox(width: 30),
                        Column(
                          children: [
                            Icon(Icons.add, color: Colors.white70),
                            Text("Watchlist", style: TextStyle(color: Colors.white30))
                          ],
                        ),
                        SizedBox(width: 30),
                        Column(
                          children: [
                            Icon(Icons.share, color: Colors.white70),
                            Text("Share", style: TextStyle(color: Colors.white30))
                          ],
                        ),
                        SizedBox(width: 30),
                        Column(
                          children: [
                            Icon(Icons.save_alt, color: Colors.white70),
                            Text("Download", style: TextStyle(color: Colors.white30))
                          ],
                        ),
                        SizedBox(width: 30),
                        Column(
                          children: [
                            Icon(Icons.thumb_up_off_alt_outlined, color: Colors.white70),
                            Text("Like", style: TextStyle(color: Colors.white30))
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Text("More Like This",
                            style: TextStyle(color: Colors.white70, fontSize: 18)),
                      ],
                    ),
                  ),
                  Container(
                    height: 350,
                    child: GridView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: lis.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2 / 1.5,
                      ),
                      itemBuilder: (context, index) {
                        return Container(
                          height: 60,
                          width: 160,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(lis[index].image),
                              fit: BoxFit.fill,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget langButton(String lang) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedLang = lang;
          showLanguages = false;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selectedLang == lang ? Colors.white24 : Colors.transparent,
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          lang,
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      ),
    );
  }
}

class Model {
  String? image;
  Model(this.image);
}

List lis = data.map((e) => Model(e["image"]!)).toList();

var data = [
  {"image": "assets/jio1.jpg"},
  {"image": "assets/jio2.jpg"},
  {"image": "assets/jio3.jpg"},
  {"image": "assets/jio4.jpg"},
  {"image": "assets/jio5.jpg"},
  {"image": "assets/jio6.jpg"},
  {"image": "assets/jio7.jpg"},
  {"image": "assets/jio8.jpg"},
];
