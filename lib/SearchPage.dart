import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();

  final Map<String, Map<String, String>> movies = {
    "umbrella": {
      "title": "The Umbrella",
      "category": "Drama",
      "image": "https://i.imgur.com/QkZ4KqK.jpg",
      "description":
          "A young woman in a small town is trapped by an endless rainstorm and discovers a mysterious secret.",
    },
    "story of 7": {
      "title": "A Story of 7",
      "category": "Action",
      "image": "https://i.imgur.com/xFQ0U1S.jpg",
      "description":
          "Seven strangers meet in unexpected circumstances and uncover a deep conspiracy.",
    },
    "love story": {
      "title": "Love Story",
      "category": "Romance",
      "image": "https://i.imgur.com/qn7K5cE.jpg",
      "description":
          "Two hearts collide in a world that doesn’t believe in destiny.",
    },
  };

  List<Map<String, String>> searchResults = [];

  void _searchMovies(String query) {
    final lowerQuery = query.trim().toLowerCase();

    if (lowerQuery.isEmpty) {
      setState(() {
        searchResults = [];
      });
      return;
    }

    setState(() {
      searchResults = movies.entries
          .where((entry) => entry.key.contains(lowerQuery))
          .map((entry) => entry.value)
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== شريط البحث =====
              Row(
                children: [
                  const Icon(Icons.search, size: 26),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onChanged: _searchMovies, // البحث الديناميكي
                      decoration: InputDecoration(
                        hintText: 'Search',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.notifications_none),
                ],
              ),
              const SizedBox(height: 20),

              // ===== نتائج البحث =====
              Expanded(
                child: searchResults.isEmpty
                    ? const Center(
                        child: Text(
                          'No results found',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: searchResults.length,
                        itemBuilder: (context, index) {
                          final movie = searchResults[index];
                          return _buildMovieCard(movie);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieCard(Map<String, String> movie) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // صورة الفيلم
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              movie["image"]!,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            movie["title"]!,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(movie["category"]!, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text(
            movie["description"]!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {},
            child: const Text(
              'Watch Now',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
