import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../splash/library_screen.dart';
import 'package:flutter/material.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _logoAnimation;
  late Animation<Offset> _loadingAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _logoAnimation = Tween<Offset>(
      begin: const Offset(0, -2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _loadingAnimation = Tween<Offset>(
      begin: const Offset(0, 2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();

    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Initialize database, API, settings, etc.
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

   Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LibrarySelectionScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/bg-d.png", fit: BoxFit.cover),
          ),

          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black26, // Colors.white12,
                    Colors.black54, // Colors.white24,
                    Colors.black87, //Colors.white38,
                    Colors.black, // Colors.white54,
                  ],
                ),
              ),
            ),
          ),

          Center(
            child: SlideTransition(
              position: _logoAnimation,
              child: Image.asset("assets/icons/group_icon.png", width: 300),
            ),
          ),

          // Loading Section
          Positioned(
            left: 0,
            right: 0,
            bottom: 45,
            child: SlideTransition(
              position: _loadingAnimation,
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SpinKitThreeBounce(
                    color: Colors.white70,
                    size: 24,
                  ),
                  SizedBox(height: 29),
                  Text(
                    "Livesongbook",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 40),
                  Text(
                    "v1.0.2",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
