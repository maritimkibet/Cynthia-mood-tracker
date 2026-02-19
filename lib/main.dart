import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MoodTrackerApp());
}

class MoodTrackerApp extends StatelessWidget {
  const MoodTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const MoodTrackerHome(),
    );
  }
}

// Model for a mood entry
class MoodEntry {
  final String emoji;
  final String label;
  final DateTime timestamp;
  final String quote;

  MoodEntry({
    required this.emoji,
    required this.label,
    required this.timestamp,
    required this.quote,
  });
}

class MoodTrackerHome extends StatefulWidget {
  const MoodTrackerHome({super.key});

  @override
  State<MoodTrackerHome> createState() => _MoodTrackerHomeState();
}

class _MoodTrackerHomeState extends State<MoodTrackerHome> {
  // List to store mood entries
  final List<MoodEntry> _moodHistory = [];

  // Available moods
  final List<Map<String, String>> _moods = [
    {'emoji': '😊', 'label': 'Happy'},
    {'emoji': '😢', 'label': 'Sad'},
    {'emoji': '😡', 'label': 'Angry'},
    {'emoji': '😴', 'label': 'Tired'},
    {'emoji': '😎', 'label': 'Cool'},
    {'emoji': '😰', 'label': 'Anxious'},
  ];

  // Inspirational quotes
  final List<String> _quotes = [
    "Every moment is a fresh beginning.",
    "Believe you can and you're halfway there.",
    "The only way to do great work is to love what you do.",
    "Life is 10% what happens to you and 90% how you react to it.",
    "Your limitation—it's only your imagination.",
    "Great things never come from comfort zones.",
    "Success doesn't just find you. You have to go out and get it.",
    "The harder you work for something, the greater you'll feel when you achieve it.",
    "Don't stop when you're tired. Stop when you're done.",
    "Wake up with determination. Go to bed with satisfaction.",
    "Do something today that your future self will thank you for.",
    "Little things make big days.",
    "It's going to be hard, but hard does not mean impossible.",
    "Don't wait for opportunity. Create it.",
    "Sometimes we're tested not to show our weaknesses, but to discover our strengths.",
    "The key to success is to focus on goals, not obstacles.",
    "Dream it. Believe it. Build it.",
    "Your attitude determines your direction.",
    "Be stronger than your excuses.",
    "The best time for new beginnings is now.",
  ];

  // Get a random quote
  String _getRandomQuote() {
    return _quotes[DateTime.now().millisecondsSinceEpoch % _quotes.length];
  }

  // Add a mood to history
  void _logMood(String emoji, String label) {
    setState(() {
      _moodHistory.insert(
        0,
        MoodEntry(
          emoji: emoji,
          label: label,
          timestamp: DateTime.now(),
          quote: _getRandomQuote(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎭 Mood Tracker'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Emoji Picker Section
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.purple.shade50,
            child: Column(
              children: [
                const Text(
                  'How are you feeling?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 15,
                  runSpacing: 15,
                  alignment: WrapAlignment.center,
                  children: _moods.map((mood) {
                    return _buildMoodButton(
                      mood['emoji']!,
                      mood['label']!,
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // Mood History Section
          Expanded(
            child: _moodHistory.isEmpty
                ? const Center(
                    child: Text(
                      'No moods logged yet.\nTap an emoji above to start!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _moodHistory.length,
                    itemBuilder: (context, index) {
                      return _buildMoodCard(_moodHistory[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // Build mood button widget
  Widget _buildMoodButton(String emoji, String label) {
    return InkWell(
      onTap: () => _logMood(emoji, label),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build mood history card
  Widget _buildMoodCard(MoodEntry entry) {
    final timeFormat = DateFormat('MMM dd, yyyy • hh:mm a');
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.purple.shade100,
                  radius: 25,
                  child: Text(
                    entry.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.label,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        timeFormat.format(entry.timestamp),
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Text(
                    '💭',
                    style: TextStyle(fontSize: 20),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      entry.quote,
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: Colors.purple.shade900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
