import 'package:flutter/material.dart';

class PracticeScreen extends StatefulWidget {
  final String title;

  const PracticeScreen({
    super.key,
    required this.title,
  });

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  String selectedAnswer = "";
  String feedback = "";

  void showFeedback(String answer) {
    setState(() {
      selectedAnswer = answer;
      if (answer == "Sure, what's up?") {
        feedback = "Great! Your response sounds friendly and confident.";
      } else if (answer == "Maybe.") {
        feedback = "Your response sounds hesitant.";
      } else if (answer == "Why?") {
        feedback = "Your response sounds direct but less friendly.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.amber[700],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header "ACTIVE PRACTICES" dan "Daily Interactions"
            const Text(
              "ACTIVE PRACTICES",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 120,
              height: 4,
              color: Colors.amber[700],
            ),
            const SizedBox(height: 16),
            const Text(
              "Daily Interactions",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 30),

            // Bubble percakapan dari teman
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.zero,
                      topRight: const Radius.circular(20),
                      bottomLeft: const Radius.circular(20),
                      bottomRight: const Radius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "Hey, are you free after class?",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Label "Responses" atau pilihan jawaban
            const Text(
              "CHOOSE YOUR RESPONSE:",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 12),

            // Tombol pilihan jawaban - aksen kuning
            _buildAnswerButton(
              answer: "Sure, what's up?",
              isSelected: selectedAnswer == "Sure, what's up?",
              onTap: () => showFeedback("Sure, what's up?"),
            ),
            const SizedBox(height: 10),
            _buildAnswerButton(
              answer: "Maybe.",
              isSelected: selectedAnswer == "Maybe.",
              onTap: () => showFeedback("Maybe."),
            ),
            const SizedBox(height: 10),
            _buildAnswerButton(
              answer: "Why?",
              isSelected: selectedAnswer == "Why?",
              onTap: () => showFeedback("Why?"),
            ),

            const SizedBox(height: 30),

            // Feedback / hasil
            if (feedback.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.amber[200]!,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      feedback.contains("Great") ? Icons.thumb_up : Icons.info_outline,
                      color: Colors.amber[700],
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        feedback,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[800],
                          height: 1.4,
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

  Widget _buildAnswerButton({
    required String answer,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.amber[700] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.amber[700]! : Colors.amber[300]!,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          answer,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : Colors.grey[800],
          ),
        ),
      ),
    );
  }
}