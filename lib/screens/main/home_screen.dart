import 'package:flutter/material.dart';
import '../song_search_engine.dart';
// import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        backgroundColor: const Color(0xFF202020),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF202020),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      "assets/icons/group_icon.png",
                      width: 100,
                      height: 100,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Livesongbook",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "v1.0.2",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.white),
              title: const Text(
                "Home",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.favorite, color: Colors.white),
              title: const Text(
                "Favorites",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.history, color: Colors.white),
              title: const Text(
                "Recent",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),

            const Divider(color: Colors.white24),

            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white),
              title: const Text(
                "Settings",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white54,
        elevation: 0,
        automaticallyImplyLeading: false,

        leadingWidth: 55,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Image.asset("assets/icons/icon.png", fit: BoxFit.contain),
        ),
        
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "live",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Text(
              "songbook",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search, size: 32),
            onPressed: () {
              showSearch(
                context: context,
                delegate: SongSearchDelegate(),
              );
            },
          ),
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.segment, size: 32),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      floatingActionButton: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white24),
        ),
        child: PopupMenuButton<String>(
          color: Colors.grey.shade900,
          onSelected: (value) {
            // Handle selected book
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: "Believer's ",
              child: Text("All books", style: TextStyle(color: Colors.white)),
            ),
            const PopupMenuItem(
              value: "Only Believe",
              child: Text("Only Believe", style: TextStyle(color: Colors.white)),
            ),
            const PopupMenuItem(
              value: "Injili",
              child: Text("Injili", style: TextStyle(color: Colors.white)),
            ),
          ],
          child: const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "All books",
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ),

      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset("assets/images/bg-d.png", fit: BoxFit.cover),
          ),

          // Optional dark overlay
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.35)),
          ),

          // Page content
          Padding(
            padding: const EdgeInsets.all(12),
            child: ListView(
              children: const [
                SongTile(number: 1, title: "Only Believe"),
                SongTile(number: 2, title: "Amazing Grace"),
                SongTile(number: 3, title: "They Come From East And West"),
                SongTile(number: 4, title: "I Love Him"),
                SongTile(number: 5, title: "Sweet Hour Of Prayer"),
                SongTile(number: 6, title: "OH, How I Love Jesus"),
                SongTile(number: 7, title: "I'm Thinking Of The Rapture"),
                SongTile(number: 8, title: "I Surrender All"),
                SongTile(number: 9, title: "Because He Lives"),
                SongTile(number: 10, title: "To God Be the Glory"),
                SizedBox(height: 90), // Space for floating button
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class SongTile extends StatelessWidget {
  final int number;
  final String title;

  const SongTile({
    super.key,
    required this.number,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.black.withOpacity(0.35),
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(
          color: Colors.white24,
        ),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.white12,
          child: Text(
            "$number",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.white54,
        ),
        onTap: () {
          // Open song
        },
      ),
    );
  }
}