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
        fontFamily: 'Roboto',
        primaryColor: const Color(0xFFE91E63),
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFFF06292),
        ),
      ),
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.white.withOpacity(0.9),
            elevation: 0,
            title: const Text(
              "OUR STORY",
              style: TextStyle(
                color: Color(0xFFC2185B),
                fontWeight: FontWeight.bold,
                letterSpacing: 3.0,
                fontSize: 18,
              ),
            ),
            centerTitle: true,
            bottom: const TabBar(
              labelColor: Color(0xFFC2185B),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xFFC2185B),
              indicatorSize: TabBarIndicatorSize.label,
              indicatorWeight: 3,
              tabs: [
                Tab(text: "First Date", icon: Icon(Icons.date_range)),
                Tab(text: "Memories", icon: Icon(Icons.favorite)),
                Tab(text: "Forever", icon: Icon(Icons.all_inclusive)),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              AnimatedTab(
                imageUrl:
                    "https://images.unsplash.com/photo-1517867065801-e20f4846059c?w=500&q=80",
                color: const Color(0xFFF06292), // Pink 300
                title: "First Date",
                subtitle: "The beginning of forever",
                description:
                    "Do you remember the butterflies? The first time our eyes met and the world stood still. It was the start of something beautiful.",
                extraContent: [
                  "Coffee Shop",
                  "Nervous Smiles",
                  "Long Talks",
                  "Sparks Fly",
                ],
                buttonText: "Relive Moment",
                buttonIcon: Icons.timelapse,
              ),
              AnimatedTab(
                imageUrl:
                    "https://images.unsplash.com/photo-1518199266791-5375a83190b7?w=500&q=80",
                color: const Color(0xFFBA68C8), // Purple 300
                title: "Sweet Memories",
                subtitle: "Every moment with you",
                description:
                    "Collecting moments, not things. Every laugh, every tear, and every adventure with you is a treasure I hold dear to my heart.",
                extraContent: [
                  "Beach Walks",
                  "Movie Nights",
                  "Travel Logs",
                  "Silly Selfies",
                ],
                buttonText: "View Gallery",
                buttonIcon: Icons.photo_album,
              ),
              AnimatedTab(
                imageUrl:
                    "https://images.unsplash.com/photo-1511988617509-a57c8a288659?w=500&q=80",
                color: const Color(0xFFE57373), // Red 300
                title: "Forever Us",
                subtitle: "Growing old together",
                description:
                    "I promise to be there for you, through thick and thin. To love you more each day than the day before, until the end of time.",
                extraContent: [
                  "Endless Love",
                  "Trust & Care",
                  "Future Plans",
                  "Growing Old",
                ],
                buttonText: "Make a Promise",
                buttonIcon: Icons.volunteer_activism,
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
            CrossAxisAlignment.center, // Center align for romantic feel
        children: [
          AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 500),
            child: Container(
              height: 400,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.imageUrl),
                  fit: BoxFit.cover,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, widget.color.withOpacity(0.8)],
                  ),
                ),
                padding: const EdgeInsets.all(40),
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontFamily:
                            'Cursive', // Tries to use a cursive font if available, else falls back
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1.2,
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
                children: [
                  Text(
                    widget.description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.8,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: widget.extraContent.map((content) {
                      return Chip(
                        label: Text(content),
                        backgroundColor: widget.color.withOpacity(0.1),
                        labelStyle: TextStyle(
                          color: widget.color,
                          fontWeight: FontWeight.bold,
                        ),
                        side: BorderSide.none,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 50),
                  ElevatedButton.icon(
                    onPressed: () => print("${widget.buttonText} pressed"),
                    icon: Icon(widget.buttonIcon),
                    label: Text(widget.buttonText),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 15,
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 8,
                      shadowColor: widget.color.withOpacity(0.5),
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
