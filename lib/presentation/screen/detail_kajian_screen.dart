import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../../utils/color_constant.dart';

class DetailKajianScreen extends StatefulWidget {

  final String account;
  final String ustadz;
  final String title;
  final String youtubeUrl;
  final String description;

  const DetailKajianScreen ({
    super.key,
    required this.account,
    required this.ustadz,
    required this.title,
    required this.youtubeUrl,
    required this.description
  });

  @override
  State<DetailKajianScreen> createState() => _DetailKajianScreenState();
}

class _DetailKajianScreenState extends State<DetailKajianScreen> {
  late YoutubePlayerController _controller;


  @override
  void initState() {
  _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(widget.youtubeUrl)!,
    flags: YoutubePlayerFlags(
      autoPlay: true,
      mute: false,
      loop: true,
    )
  );
    super.initState();
  }

  @override
  void dispose() {
   _controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(
            fontSize: 24,
            fontFamily: "PoppinsMedium",
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 25,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.greenAccent,
            onReady: (){
              _controller.addListener((){
                setState(() {});
              });
            },
          ),
          SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              child: Column(
                children: [
                  Text(
                    widget.account,
                    style: TextStyle(
                      fontFamily: "PoppinsRegular",
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    widget.ustadz,
                    style: TextStyle(
                      fontFamily: "PoppinsRegular",
                      color: Colors.red,
                      fontSize: 16
                    ),
                  ),
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontFamily: "PoppinsSemiBold",
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    widget.description,
                    style: TextStyle(
                      fontFamily: "PoppinsRegular",
                      fontSize: 16,
                      color: Colors.white30,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
