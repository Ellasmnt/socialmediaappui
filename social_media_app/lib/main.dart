import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TwittArt',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const TwitterHome(),
    );
  }
}

//-------------------------------------------------------------------------
// Home
//-------------------------------------------------------------------------
class TwitterHome extends StatelessWidget {
  const TwitterHome({super.key});
//--------Stories-----
  final List<Map<String, String>> stories = const [
    {'name': 'Your Story', 'image': 'https://static0.cbrimages.com/wordpress/wp-content/uploads/2024/09/nico-robin-and-poneglyph.jpg?w=1200&h=675&fit=crop', 'isUser': 'true'},
    {'name': 'Dani_dandan', 'image': 'https://i0.wp.com/larskrutak.com/wp-content/uploads/2012/11/9b.jpg?resize=494%2C525&ssl=1'},
    {'name': 'Aron John', 'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR4tvA03kQ1zLJRD3-B3pNp2UVz6vh92tWGaA&s'},
    {'name': 'Elskiee', 'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGHirN8oOgdHM8Zfvzzp-66p9b_56KfcMH3w&s'},
  ];
//--------Posts-----
  final List<Map<String, dynamic>> posts = const [
    {
      'username': 'Dani_dandan',
      'profileImage': 'https://i0.wp.com/larskrutak.com/wp-content/uploads/2012/11/9b.jpg?resize=494%2C525&ssl=1',
      'postImage': 'https://static01.nyt.com/images/2025/08/30/multimedia/30sp-friezeseoul-tattoos-inyt-01-mpgq/30sp-friezeseoul-tattoos-inyt-01-mpgq-articleLarge.jpg?quality=75&auto=webp&disable=upscale',
      'likes': '300',
      'caption': 'Another satisfied client.',
      'timeAgo': '10mins',
    },
    {
      'username': 'Elskiee',
      'profileImage': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGHirN8oOgdHM8Zfvzzp-66p9b_56KfcMH3w&s',
      'videoUrl': 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      'likes': '1k',
      'caption': 'Cute bee in my garden #video #photography',
      'timeAgo': '3hr',
    },
  ];

  @override
  Widget build(BuildContext context) {
    const Color twitterBlack = Color(0xFF000000);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: twitterBlack,
        appBar: AppBar(
          backgroundColor: twitterBlack,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.5),
            child: Container(color: Colors.grey.withOpacity(0.2), height: 0.5),
          ),
          leading: const Padding(
            padding: EdgeInsets.all(10.0),
            child: CircleAvatar(
              backgroundImage: NetworkImage('https://static0.cbrimages.com/wordpress/wp-content/uploads/2024/09/nico-robin-and-poneglyph.jpg?w=1200&h=675&fit=crop'),
            ),
          ),
          title: ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.blueAccent, Colors.cyanAccent, Colors.blue],//---------color of the text logo
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: const Text(
              'TwittArt', //------Text Logo
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic,
                letterSpacing: -2,
                fontFamily: 'serif',
              ),
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.settings_outlined, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),

        //-----stories
        body: ListView.builder(
          itemCount: posts.length + 1,
          itemBuilder: (context, index) {

            if (index == 0) {
              return Container(
                height: 100,
                decoration: BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.2), width: 0.5)),
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: stories.length,
                  itemBuilder: (context, storyIndex) {
                    final story = stories[storyIndex];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.blue, width: 2),
                            ),
                            child: CircleAvatar(
                              radius: 25,
                              backgroundImage: NetworkImage(story['image']!),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            }
            //Layout NG Post
            final post = posts[index - 1];

            return Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.2), width: 0.5)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(post['profileImage']),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              post['username'],
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '@${post['username'].toLowerCase().replaceAll(' ', '_')} · ${post['timeAgo']}',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                              ),
                            ),
                            Icon(Icons.more_horiz, color: Colors.grey.shade500, size: 20),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            post['caption'],
                            style: const TextStyle(fontSize: 15, height: 1.3, color: Colors.white),
                          ),
                        ),

                        if (post['videoUrl'] != null)
                          TweetVideoPlayer(videoUrl: post['videoUrl'])
                        else if (post['postImage'] != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.network(
                                post['postImage'],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
//-------------------------------------------------------------------------
            //icon for like,comment, reposts and share
//-------------------------------------------------------------------------
                        Padding(
                          padding: const EdgeInsets.only(top: 12, right: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildTweetAction(Icons.chat_bubble_outline, '24'),
                              _buildTweetAction(Icons.repeat, '12'),
                              _buildTweetAction(Icons.favorite_border, post['likes']),
                              _buildTweetAction(Icons.share_outlined, ''),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
//-------------------------------------------------------------------------
        //for the floating icon  add new post
//-------------------------------------------------------------------------
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.blue,
          shape: const CircleBorder(),
          child: const Icon(Icons.brush, color: Colors.white, size: 28),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: twitterBlack,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey.shade600,
          items: const [
            //-----------navigation par
            BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.palette_outlined), label: 'Art Search'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Notifications'),
            BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: 'Messages'),
          ],
        ),
      ),
    );
  }

  Widget _buildTweetAction(IconData icon, String count) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade500),
        const SizedBox(width: 4),
        Text(
          count,
          style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
        ),
      ],
    );
  }
}

// --- VIDEO PLAYER WIDGET ---
class TweetVideoPlayer extends StatefulWidget {
  final String videoUrl;
  const TweetVideoPlayer({super.key, required this.videoUrl});

  @override
  State<TweetVideoPlayer> createState() => _TweetVideoPlayerState();
}

class _TweetVideoPlayerState extends State<TweetVideoPlayer> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
      });
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Container(
          color: Colors.black,
          child: AspectRatio(
            aspectRatio: _isInitialized ? _controller.value.aspectRatio : 16 / 9,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (_isInitialized)
                  VideoPlayer(_controller)
                else
                  const CircularProgressIndicator(color: Colors.blue),

                // Play/Pause Overlay
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _controller.value.isPlaying ? _controller.pause() : _controller.play();
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Icon(
                        _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                        color: Colors.white.withOpacity(_controller.value.isPlaying ? 0 : 0.7),
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}