import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class BunnyVideo extends StatefulWidget {
  const BunnyVideo({super.key});

  @override
  State<BunnyVideo> createState() => _BunnyVideoState();
}

class _BunnyVideoState extends State<BunnyVideo> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller =
        VideoPlayerController.networkUrl(
            Uri.parse(
              'https://video-test-zone.b-cdn.net/_folderName/index.m3u8',
            ),
          )
          ..initialize().then((_) {
            // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
            setState(() {});
          });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Play Uploaded bunny Video")),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    )
                  : CircularProgressIndicator(),
            ),
          ),
          SizedBox(
            height: 40,
            width: 200,
            child: ValueListenableBuilder(
              valueListenable: _controller,
              builder: (context, value, child) {
                return ElevatedButton.icon(
                  onPressed: () {
                    value.isPlaying ? _controller.pause() : _controller.play();
                  },
                  icon: value.isPlaying
                      ? Icon(Icons.play_arrow)
                      : Icon(Icons.pause),
                  label: Text(value.isPlaying ? "Pause" : "Play"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }
}
