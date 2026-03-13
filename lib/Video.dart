import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoListPage extends StatelessWidget {
  final List<Map<String, String>> videos = [
    {
      'url': 'https://youtu.be/2RToTUtuw0s?si=JrAwoYjxBDqgS2Pw',
      'title': 'فيديو 1',
    },
    {
      'url': 'https://youtu.be/eJKBWZ0eTWs?si=jW8SU7Sp0b8w-1PE',
      'title': 'فيديو 2',
    },
    {
      'url': 'https://youtu.be/szGEf7sFv5I?si=gMYq2d-Bpa1V0zFP',
      'title': 'فيديو 3',
    },
    {
      'url': 'https://youtu.be/Vp-uk9fPtmA?si=xulD2MugEcN3hHTn',
      'title': 'فيديو 4',
    },
    {
      'url': 'https://youtu.be/NB_Hws-d6ok?si=4U4YGck2rkYaCkjh',
      'title': 'فيديو 5',
    },
    {
      'url': 'https://youtu.be/DiltG9a6MTA?si=-3RsIyetJZ8omVO8',
      'title': 'فيديو 6',
    },
    {
      'url': 'https://youtu.be/maVBlUDZ2Lk?si=nj8E4usZ5Wa-S3_t',
      'title': 'فيديو 7',
    },
    {
      'url': 'https://youtu.be/vj-Ss36cw7E?si=_vaMB3XRNo8gVzyd',
      'title': 'فيديو 8',
    },
    {
      'url': 'https://youtu.be/ZmqbTRDW4Ec?si=VVbEowtPm1BuPi7r',
      'title': 'فيديو 9',
    },
    {
      'url': 'https://youtu.be/i_zmnIgam8k?si=dTNJZj4AsQPbPCLW',
      'title': 'فيديو 10',
    },
    {
      'url': 'https://youtu.be/NlqiUaRD_iY?si=8cDYsUfsN9WPYWGm',
      'title': 'فيديو 11',
    },
    {
      'url': 'https://youtu.be/iX2ihy2kwjo?si=MeUsT5XCOsHUS8Hn',
      'title': 'فيديو 12',
    },
    {
      'url': 'https://youtu.be/KztH7bUBQ2Q?si=KBaROPbOgKUEnS-_',
      'title': 'فيديو 13',
    },
    {
      'url': 'https://youtu.be/esZuuM-Qtb8?si=huUpJF2CsKQv2W3_',
      'title': 'فيديو 14',
    },
    {
      'url': 'https://youtu.be/Iiip9YK4qsE?si=f0ru6hQhK0yHWWL4',
      'title': 'فيديو 15',
    },
    {
      'url': 'https://youtu.be/esZuuM-Qtb8?si=JXQ2mtZrPvxr7z05',
      'title': 'فيديو 16',
    },
    {
      'url': 'https://youtu.be/C8vTqYZmYgk?si=hKH4O1G6B9ecobxK',
      'title': 'فيديو 17',
    },
    {
      'url': 'https://youtu.be/N9cNYyEhAYQ?si=3fdEnkc_9jgm629i',
      'title': 'فيديو 18',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الفيديوهات')),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final videoId = YoutubePlayer.convertUrlToId(videos[index]['url']!)!;
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      VideoPlayerPage(videoUrl: videos[index]['url']!),
                ),
              );
            },
            child: Column(
              children: [
                Image.network(
                  'https://img.youtube.com/vi/$videoId/0.jpg',
                  height: 120,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 5),
                Text(videos[index]['title']!, textAlign: TextAlign.center),
              ],
            ),
          );
        },
      ),
    );
  }
}
