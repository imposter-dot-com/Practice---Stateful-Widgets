import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ScoreCardList(),
    );
  }
}

class ScoreCardList extends StatelessWidget {
  const ScoreCardList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent[300],
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: const [
            ScoreCard(title: "My score in Flutter", initialScore: 5),
            SizedBox(height: 20),
            ScoreCard(title: "My score in Dart", initialScore: 3),
            SizedBox(height: 20),
            ScoreCard(title: "My score in React", initialScore: 10),
          ],
        ),
      ),
    );
  }
}

class ScoreCard extends StatefulWidget {
  final String title;
  final int initialScore;
  final int maxScore;

  const ScoreCard({
    super.key,
    required this.title,
    this.initialScore = 0,
    this.maxScore = 10,
  });

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> {
  late int score;

  @override
  void initState() {
    super.initState();
    score = widget.initialScore;
  }

  void decreaseScore() {
    setState(() {
      if (score > 0) score--;
    });
  }

  void increaseScore() {
    setState(() {
      if (score < widget.maxScore) score++;
    });
  }

  @override
  Widget build(BuildContext context) {
    double percent = score / widget.maxScore;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: decreaseScore,
                icon: const Icon(Icons.remove),
                iconSize: 30,
              ),
              const SizedBox(width: 20),
              IconButton(
                onPressed: increaseScore,
                icon: const Icon(Icons.add),
                iconSize: 30,
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            height: 25,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Stack(
              children: [
                FractionallySizedBox(
                  widthFactor: percent,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius: BorderRadius.circular(15),
                    ),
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
