import 'package:flutter/material.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<Map<String, dynamic>> _posts = [
    {
      'username': 'usuario_exemplo',
      'userImage': 'https://picsum.photos/seed/user1/50/50',
      'postImage': 'https://picsum.photos/seed/post1/400/300',
      'caption': 'Deus ajuda quem cedo madruga',
      'isLiked': false,
      'likes': 120,
    },
    {
      'username': 'desenvolvedor_iniciante',
      'userImage': 'https://picsum.photos/seed/user2/50/50',
      'postImage': 'https://picsum.photos/seed/post2/400/300',
      'caption': 'Atividade fim de semana é paia',
      'isLiked': true,
      'likes': 45,
    },
    {
      'username': 'flutter_br',
      'userImage': 'https://picsum.photos/seed/user3/50/50',
      'postImage': 'https://picsum.photos/seed/post3/400/300',
      'caption': 'Vai fogão!!.',
      'isLiked': false,
      'likes': 980,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Instagram Clone',
          style: TextStyle(fontFamily: 'serif', fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          final post = _posts[index];
          return PostWidget(
            post: post,
            onLikeChanged: () {
               setState(() {
                 post['isLiked'] = !post['isLiked'];
                 if (post['isLiked']) {
                   post['likes']++;
                 } else {
                   post['likes']--;
                 }
               });
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.movie_creation_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
    );
  }
}

class PostWidget extends StatelessWidget {
  final Map<String, dynamic> post;
  final VoidCallback onLikeChanged;

  const PostWidget({
    super.key,
    required this.post,
    required this.onLikeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(post['userImage']),
                radius: 16,
              ),
              const SizedBox(width: 8),
              Text(
                post['username'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const Icon(Icons.more_vert),
            ],
          ),
        ),

        Image.network(
          post['postImage'],
          width: double.infinity,
          height: 300,
          fit: BoxFit.cover,
        ),

        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              IconButton(
                icon: Icon(
                  post['isLiked'] ? Icons.favorite : Icons.favorite_border,
                  color: post['isLiked'] ? Colors.red : null,
                ),
                onPressed: onLikeChanged,
              ),
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline),
                onPressed: () {

                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text('Comentário em breve para o post de ${post['username']}')),
                   );
                },
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {},
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.bookmark_border),
                onPressed: () {},
              ),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            '${post['likes']} curtidas',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: [
                TextSpan(
                  text: '${post['username']} ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: post['caption']),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
