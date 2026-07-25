import 'dart:ui';
import 'package:flutter/material.dart';
import '../main/home_screen.dart';

class LibrarySelectionScreen extends StatefulWidget {
  const LibrarySelectionScreen({super.key});

  @override
  State<LibrarySelectionScreen> createState() =>
      _LibrarySelectionScreenState();
}

class LibraryItem {
  final String title;
  final String subtitle;
  final IconData icon;
  bool selected;

  LibraryItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.selected = false,
  });
}

class _LibrarySelectionScreenState
    extends State<LibrarySelectionScreen> {

  final libraries = [
    LibraryItem(
      title: "Only Believe",
      subtitle: "222 Songs",
      icon: Icons.menu_book,
    ),
    LibraryItem(
      title: "Nyimbo za Injili",
      subtitle: "213 Songs",
      icon: Icons.menu_book,
    ),
    LibraryItem(
      title: "Lily of The Valley",
      subtitle: "490 Songs",
      icon: Icons.menu_book
    ),
    LibraryItem(
      title: "Believer's",
      subtitle: "1085 Songs",
      icon: Icons.menu_book,
    ),
    LibraryItem(
      title: "Third Exodus",
      subtitle: "1040 Songs",
      icon: Icons.menu_book,
    ),
    LibraryItem(
      title: "Amatera Ye'Nchiri",
      subtitle: "210 Songs",
      icon: Icons.menu_book,
    ),
  ];

  int get selected =>
      libraries.where((e) => e.selected).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// BACKGROUND
          Positioned.fill(
            child: Image.asset(
              "assets/images/bg-d.png", // your image
              fit: BoxFit.cover,
            ),
          ),

          /// DARK OVERLAY
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(.32),
            ),
          ),

          SafeArea(
            child: Column(
              children: [

                /// HEADER
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [

                      Image.asset(
                        "assets/icons/icon.png", // your logo
                        width: 50,
                        height: 50,
                      ),

                      const SizedBox(width: 14),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Live",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Songbook",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Choose Libraries",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.fromLTRB(22,8,22,18),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Select the libraries you want installed.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18),
                    itemCount: libraries.length,
                    itemBuilder: (context, index) {

                      final lib = libraries[index];

                      return Padding(
                        padding:
                        const EdgeInsets.only(bottom: 14),
                        child: ClipRRect(
                          borderRadius:
                          BorderRadius.circular(20),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.08),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white24),
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: CheckboxListTile(
                                value: lib.selected,
                                activeColor: Colors.deepPurple,
                                checkColor: Colors.white,
                                onChanged: (v) {
                                  setState(() {
                                    lib.selected = v!;
                                  });
                                },
                                secondary: CircleAvatar(
                                  radius: 24,
                                  backgroundColor: Colors.grey.withOpacity(.2),
                                  child: Icon(
                                    lib.icon,
                                    color: Colors.white,
                                  ),
                                ),
                                title: Text(
                                  lib.title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  lib.subtitle,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ),
                            ),
                          )
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          /// FLOATING INSTALL BUTTON
          Positioned(
            right: 20,
            bottom: 30,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xff1F1F1F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(18),
                ),
              ),
              onPressed: selected == 0 ? null : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.download),
              label: Text(
                "Install ($selected)",
              ),
            ),
          ),
        ],
      ),
    );
  }
}