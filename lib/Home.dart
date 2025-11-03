import 'package:flutter/material.dart';
import 'ProfilePage.dart';
import 'SearchPage.dart';
import 'content.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // الصفحات اللي هنتنقل بينها
  final List<Widget> _pages = [
    const HomeContent(),
    const SearchPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Stack(
          children: [
            _pages[_selectedIndex],

            // شريط الأيقونات في الأسفل
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavIcon(Icons.home, 0),
                    _buildNavIcon(Icons.search, 1),
                    _buildNavIcon(Icons.person, 2),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة لبناء أيقونة التنقل
  Widget _buildNavIcon(IconData icon, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Icon(
        icon,
        size: 32,
        color: isSelected ? Colors.deepOrange : Colors.grey[600],
      ),
    );
  }
}

// ==========================
// محتوى صفحة الهوم
// ==========================
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> movies = [
      {'title': 'Avatar', 'image': 'https://picsum.photos/200/300?1'},
      {'title': 'Inception', 'image': 'https://picsum.photos/200/300?2'},
      {'title': 'Interstellar', 'image': 'https://picsum.photos/200/300?3'},
      {'title': 'The Batman', 'image': 'https://picsum.photos/200/300?4'},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          'Filmey 🎬',
          style: TextStyle(
            color: Colors.deepOrange,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            // قسم الأفلام
            const Text(
              "Popular Movies",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Content(movies: movies),
            const SizedBox(height: 20),
            const Text(
              "Recommended for You",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Content(movies: movies),
            const SizedBox(height: 20),
            const Text(
              "Top Rated",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Content(movies: movies),
          ],
        ),
      ),
    );
  }
}
