import 'package:flutter/material.dart';

class SongSearchDelegate extends SearchDelegate<String> {
  final List<String> songs = [
    "Amazing Grace",
    "How Great Thou Art",
    "Blessed Assurance",
    "Rock of Ages",
    "Nearer My God to Thee",
    "Holy Holy Holy",
    "Great Is Thy Faithfulness",
    "I Surrender All",
    "Because He Lives",
    "To God Be the Glory",
  ];

  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context).copyWith(
      scaffoldBackgroundColor: Colors.grey.shade900,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.grey.shade900,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.08),
            width: 1,
          ),
        ),
      ),
      textTheme: Theme.of(context).textTheme.copyWith(
        titleLarge: const TextStyle(
          color: Colors.white,
          fontSize: 18,
        ),
      ),
      iconTheme: const IconThemeData(
        color: Colors.white,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: Colors.white,
      ),
    );
  }

  @override
  String get searchFieldLabel => "Search songs...";

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = "";
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ""),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = songs.where((song) {
      return song.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return _buildSongList(results);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = songs.where((song) {
      return song.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return _buildSongList(results);
  }

  Widget _buildSongList(List<String> results) {
    if (results.isEmpty) {
      return const Center(
        child: Text("OOPS! Seems there's no such song here!", style: TextStyle(color: Colors.white)),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(
            Icons.history,
            color: Colors.white70,
          ),
          title: Text(
            results[index],
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right,
            color: Colors.white54,
          ),
          onTap: () {
            close(context, results[index]);
          },
        );
      },
    );
  }
}