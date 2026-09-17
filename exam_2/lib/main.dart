import 'package:flutter/material.dart';

void main() {
  runApp(const SocialsApp());
}

class SocialsApp extends StatelessWidget {
  const SocialsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Social',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121317),
      ),

      home: const SocialDashboard(),
    );
  }
}

class Social {
  final String name;
  final String status;
  final bool isUnread;
  final String? lastMessage;


  Social({
    required this.name,
    required this.status,
    this.isUnread = false,
    this.lastMessage,
  });
}


final List<Social> valorantList = [
  Social(name: 'MissYouLikeKrazy', status: 'Online - VALORANT', isUnread: true, lastMessage: 'GG WP!'),
  Social(name: 'bread', status: 'Playing - VALORANT', lastMessage: 'In a competitive match right now'),
  Social(name: 'The14th', status: 'Playing - VALORANT'),
];

final List<Social> onlineList = [
  Social(name: 'Carlvenish', status: 'Away - Riot Mobile', lastMessage: 'Catch you later.'),
  Social(name: 'D1yah', status: 'Away - Riot Mobile', isUnread: true),
];

class SocialDashboard extends StatelessWidget {
  const SocialDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121317),
        elevation: 0,
        title: const Text('Social', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          IconButton(icon: const Icon(Icons.message_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.person_add_alt_1_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 6),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.red, width: 2),
                    ),
                  ),
                  child: const Text(
                    'Friends',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 20),
                const Text('Messages', style: TextStyle(color: Colors.grey)),
                const SizedBox(width: 20),
                const Text('Requests', style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 15),


            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1C1E22),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 20),


            Expanded(
              child: ListView(
                children: [
                  _buildSectionHeader('VALORANT', valorantList.length),
                  _buildCategoryList(valorantList),
                  const SizedBox(height: 20),
                  _buildSectionHeader('Online', onlineList.length),
                  _buildCategoryList(onlineList),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, int count) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          if (title == 'VALORANT') const Icon(Icons.local_fire_department, color: Colors.red, size: 18),
          const SizedBox(width: 4),
          Text(
            '$title  $count',
            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(List<Social> list) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final user = list[index];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Stack(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFF1C1E22),
                child: Icon(Icons.person, color: Colors.white70),
              ),

              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: user.status.contains('Playing') ? Colors.green : Colors.amber,
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF121317), width: 2),
                  ),
                ),
              )
            ],
          ),

          title: Text(
            user.name.isEmpty ? 'Unknown User' : user.name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            user.status,
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
          trailing: user.isUnread
              ? Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle))
              : null,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatRoomScreen(user: user),
              ),
            );
          },
        );
      },
    );
  }
}


class ChatRoomScreen extends StatelessWidget {
  final Social user;
  const ChatRoomScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF121317),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user.name.isEmpty ? 'Unknown User' : user.name),
            Text(user.status, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Text(

                user.lastMessage ?? 'No message available.',
                style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C1E22),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Send a message',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.grey),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
