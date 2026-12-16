import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../screens/video_player_screen.dart';
import '../utils/next_screen.dart';

/// A YouTube video embedded in lesson HTML (an <iframe>).
///
/// Shown as the video's thumbnail; tapping opens the full-screen YouTube
/// player. pod_player cannot be used here: it extracts raw streams with
/// youtube_explode, which YouTube blocks ("does not contain any playable
/// streams"), while the embedded YouTube player keeps working.
class YoutubeEmbedTile extends StatelessWidget {
  const YoutubeEmbedTile({super.key, required this.videoUrl});

  final String videoUrl;

  @override
  Widget build(BuildContext context) {
    final String? videoId = YoutubePlayer.convertUrlToId(videoUrl);
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Material(
        color: Colors.black,
        child: InkWell(
          onTap: () => NextScreen.iOS(context, VideoPlayerScreen(videoUrl: videoUrl)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (videoId != null)
                CachedNetworkImage(
                  imageUrl: 'https://img.youtube.com/vi/$videoId/hqdefault.jpg',
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => const SizedBox.shrink(),
                ),
              const Center(
                child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
