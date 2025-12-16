import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto', // Default clean font
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              "NATURE",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
                fontSize: 16,
              ),
            ),
            centerTitle: true,
            bottom: const TabBar(
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.black,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorWeight: 2,
              tabs: [
                Tab(text: "Forest"),
                Tab(text: "Love"),
                Tab(text: "Peace"), // "Happy" -> "Peace" for more minimal vibe
              ],
            ),
          ),
          body: TabBarView(
            children: [
              AnimatedTab(
                imageUrl:
                    "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=500&q=80",
                color: const Color(0xFF2E7D32), // Muted Green
                title: "Deep Forest",
                subtitle: "Tranquility in the woods",
                description:
                    "Nature in its purest form offers a sanctuary for the soul. Breathe in the calmness of the ancient trees and misty mountains.",
                extraContent: [
                  "Ancient Trees",
                  "Mountain Peaks",
                  "Morning Mist",
                  "Clear Streams",
                ],
                buttonText: "Explore",
                buttonIcon: Icons.arrow_forward,
              ),
              AnimatedTab(
                imageUrl:
                    "https://images.unsplash.com/photo-1518199266791-5375a83190b7?w=500&q=80",
                color: const Color(0xFFD81B60), // Muted Pink
                title: "Love Nature",
                subtitle: "Protect what we love",
                description:
                    "Caring for our planet is the ultimate act of love. Let us preserve the beauty of our world for generations to come.",
                extraContent: [
                  "Eco Balance",
                  "Planet Protection",
                  "Sustainable Life",
                  "Green Future",
                ],
                buttonText: "Join Movement",
                buttonIcon: Icons.favorite_border,
              ),
              AnimatedTab(
                imageUrl:
                    "https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=500&q=80",
                color: const Color(0xFF00796B), // Muted Teal
                title: "Inner Peace",
                subtitle: "Find yourself in nature",
                description:
                    "True happiness is found in the silence of nature. Disconnect to reconnect with your inner self and find serenity.",
                extraContent: [
                  "Mindfulness",
                  "Meditation",
                  "Soul Healing",
                  "Positive Energy",
                ],
                buttonText: "Find Peace",
                buttonIcon: Icons.self_improvement,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedTab extends StatefulWidget {
  final String imageUrl;
  final Color color;
  final String title;
  final String subtitle;
  final String description;
  final List<String> extraContent;
  final String buttonText;
  final IconData buttonIcon;

  const AnimatedTab({
    required this.imageUrl,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.extraContent,
    required this.buttonText,
    required this.buttonIcon,
  });

  @override
  _AnimatedTabState createState() => _AnimatedTabState();
}

class _AnimatedTabState extends State<AnimatedTab> {
  final ScrollController _scrollController = ScrollController();
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          _opacity = 1.0;
        });
      }
    });
  }

  void _onScroll() {
    double offset = _scrollController.offset;
    double newOpacity = 1.0 - (offset / 400).clamp(0.0, 0.5);
    if (newOpacity != _opacity) {
      setState(() {
        _opacity = newOpacity;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start, // Left align for minimal feel
        children: [
          AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 500),
            child: Container(
              height: 350,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.imageUrl),
                  fit: BoxFit.cover,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(0),
                  bottomRight: Radius.circular(0),
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
                  ),
                ),
                padding: const EdgeInsets.all(30),
                alignment: Alignment.bottomLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(30),
            child: AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(milliseconds: 700),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.8,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: widget.extraContent.map((content) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey[300]!),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          content,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 40),
                  Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      onPressed: () => print("${widget.buttonText} pressed"),
                      icon: Icon(widget.buttonIcon, size: 18),
                      label: Text(widget.buttonText),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: widget.color,
                        side: BorderSide(color: widget.color),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        textStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            0,
                          ), // Sharp corners
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
