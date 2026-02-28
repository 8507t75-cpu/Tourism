import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../globals.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _controller;
  bool _isError = false;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    // ضبط الفيديو من خلال المسار المضاف في Assets
    _controller = VideoPlayerController.asset('assets/videos/jordan.mp4')
      ..initialize().then((_) {
        // تحديث الشاشة عندما يكون الفيديو جاهزاً للعرض
        setState(() {});
        // قمنا بإيقاف التشغيل التلقائي (Auto-play) بناءً على طلب المستخدم
        _controller.setLooping(true);
      }).catchError((error) {
        setState(() {
          _isError = true;
        });
      });
  }

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
      _controller.setVolume(_isMuted ? 0.0 : 1.0);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            isEnglish ? 'Beauty of Jordan' : 'جمال الأردن',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        body: Center(
          child: _isError
              ? Text(
                  isEnglish ? 'An error occurred while loading the video' : 'حدث خطأ أثناء تحميل الفيديو',
                  style: const TextStyle(color: Colors.white),
                )
              : _controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          VideoPlayer(_controller),
                          
                          // زر كتم / تشغيل الصوت
                          Positioned(
                            top: 10,
                            right: 10,
                            child: IconButton(
                              iconSize: 32,
                              icon: Icon(
                                _isMuted ? Icons.volume_off : Icons.volume_up,
                                color: Colors.white.withOpacity(0.8),
                              ),
                              onPressed: _toggleMute,
                            ),
                          ),

                          VideoProgressIndicator(
                            _controller,
                            allowScrubbing: true,
                            colors: VideoProgressColors(
                              playedColor: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          Center(
                            child: IconButton(
                              iconSize: 64,
                              icon: Icon(
                                _controller.value.isPlaying
                                    ? Icons.pause_circle_outline
                                    : Icons.play_circle_outline,
                                color: Colors.white.withOpacity(0.7),
                              ),
                              onPressed: () {
                                setState(() {
                                  _controller.value.isPlaying
                                      ? _controller.pause()
                                      : _controller.play();
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  : const CircularProgressIndicator(color: Colors.white),
        ),
      ),
    );
  }
}
