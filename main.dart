import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// StatelessWidget — UI does not change dynamically
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false, // removes the debug banner from top-right corner
      theme: ThemeData.dark(), // use dark theme as base
      home: Scaffold(
        // AppBar section
        appBar: AppBar(
          title: const Text(
            "My Stylish Flutter App", // title of app
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          backgroundColor: Colors.deepPurpleAccent, // nice purple color
          centerTitle: true, // center the title text
          elevation: 10, // small shadow effect
        ),

        // Body section
        body: Container(
          // Container for background color or gradient
          decoration: const BoxDecoration(
            // Linear gradient from top-left to bottom-right
            gradient: LinearGradient(
              colors: [
                Color(0xFF6A11CB), // Purple shade
                Color(0xFF2575FC), // Blue shade
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          // Center widget to keep content at the center
          child: Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // center vertically
              children: [
                // Greeting text
                const Text(
                  "Welcome to Flutter 💙",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 20), // space between widgets

                const Text(
                  "Let's build something amazing!",
                  style: TextStyle(fontSize: 18, color: Colors.white70),
                ),

                const SizedBox(height: 40),

                // A styled Elevated Button
                ElevatedButton(
                  onPressed: () {
                    // When button is clicked, it shows a SnackBar message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("You pressed the button! 😊"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.deepPurpleAccent, // button color
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15), // padding inside button
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30), // rounded button
                    ),
                    elevation: 8, // button shadow
                  ),
                  child: const Text(
                    "Click Me",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

