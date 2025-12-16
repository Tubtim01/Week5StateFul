import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Counter()));
}

class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int candy = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Soft background
      appBar: AppBar(
        title: const Text("Counter", style: TextStyle(color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "CANDY COUNT",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 2.0,
                color: Colors.black45,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "$candy",
              style: const TextStyle(
                fontSize: 120,
                fontWeight: FontWeight.w200, // Thin modern font
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionButton(
                  icon: Icons.remove,
                  onPressed: () => setState(() => candy--),
                ),
                const SizedBox(width: 30),
                _buildActionButton(
                  icon: Icons.refresh,
                  onPressed: () => setState(() => candy = 0),
                  isReset: true,
                ),
                const SizedBox(width: 30),
                _buildActionButton(
                  icon: Icons.add,
                  onPressed: () => setState(() => candy++),
                ),
              ],
            ),
            const SizedBox(height: 40),
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Warning"),
                    content: const Text(
                      "This feature is disabled to prevent app crash.",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("Close"),
                      ),
                    ],
                  ),
                );
              },
              child: Text(
                "Do not press",
                style: TextStyle(color: Colors.red[300]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool isReset = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(50),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isReset ? Colors.grey[200] : Colors.black87,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(
            icon,
            color: isReset ? Colors.black87 : Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}
