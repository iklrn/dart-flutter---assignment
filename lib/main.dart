import 'package:flutter/material.dart';

void main() {
  runApp(const SaudiExploreApp());
}

class SaudiExploreApp extends StatelessWidget {
  const SaudiExploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Saudi Explore',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Using MediaQuery to adapt image width
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saudi Wonders', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            "Discover Destinations",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.indigo),
          ),
          const SizedBox(height: 20),
          
          // Destination 1
          buildPlaceItem(
            context, 
            screenWidth, 
            "Al-Ula Heritage", 
            "Experience the magic of ancient civilizations.", 
            "https://picsum.photos/id/1015/600/400",
            Colors.orangeAccent
          ),
          
          const SizedBox(height: 20),
          
          // Destination 2
          buildPlaceItem(
            context, 
            screenWidth, 
            "Riyadh City", 
            "A modern metropolis with a traditional soul.", 
            "https://picsum.photos/id/1016/600/400",
            Colors.deepPurpleAccent
          ),

          const SizedBox(height: 20),

          // Destination 3
          buildPlaceItem(
            context, 
            screenWidth, 
            "Red Sea Coast", 
            "Crystal clear waters and vibrant coral reefs.", 
            "https://picsum.photos/id/1018/600/400",
            Colors.cyan
          ),
        ],
      ),
    );
  }

  // Custom function to build the UI cards
  Widget buildPlaceItem(BuildContext context, double width, String title, String desc, String imgUrl, Color accentColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Image widget using MediaQuery for size
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.network(
              imgUrl,
              height: 200,
              width: width,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: accentColor),
                ),
                const SizedBox(height: 8),
                Text(
                  desc,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 16),
                // Button and Navigator
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsPage(placeName: title, primaryColor: accentColor),
                        ),
                      );
                    },
                    child: const Text("Explore Now"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Second Screen (Creativity Area)
class DetailsPage extends StatelessWidget {
  final String placeName;
  final Color primaryColor;

  const DetailsPage({super.key, required this.placeName, required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(placeName),
        backgroundColor: primaryColor,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.stars_rounded, size: 100, color: primaryColor),
            const SizedBox(height: 20),
            Text(
              "Welcome to $placeName",
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              "This page showcases a unique layout for every destination. Use your creativity here to add galleries, maps, or local reviews!",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),
            const SizedBox(height: 40),
            OutlinedButton(
              style: OutlinedButton.styleFrom(foregroundColor: primaryColor),
              onPressed: () => Navigator.pop(context),
              child: const Text("Return to Home"),
            ),
          ],
        ),
      ),
    );
  }
}