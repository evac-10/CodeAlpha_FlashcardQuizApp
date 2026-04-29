import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'flashcard_editor.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard Quiz',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const FlashcardView(),
    );
  }
}

class FlashcardView extends StatefulWidget {
  const FlashcardView({super.key});

  @override
  State<FlashcardView> createState() => _FlashcardViewState();
}

class _FlashcardViewState extends State<FlashcardView>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  bool showAnswer = false;

  late AnimationController _flipController;

  final List<Map<String, String>> flashcards = [
    {"question": "1. What is the capital of France?", "answer": "Paris"},
    {
      "question": "2. Who wrote 'Romeo and Juliet'?",
      "answer": "William Shakespeare",
    },
    {
      "question": "3. What is the largest planet in our solar system?",
      "answer": "Jupiter",
    },
    {"question": "4. In which year did World War II end?", "answer": "1945"},
    {
      "question": "5. Who painted the Mona Lisa?",
      "answer": "Leonardo da Vinci",
    },
    {
      "question": "6. What is the smallest country in the world?",
      "answer": "Vatican City",
    },
    {"question": "7. Who discovered gravity?", "answer": "Isaac Newton"},
    {
      "question": "8. What is the longest river in the world?",
      "answer": "The Nile River",
    },
    {
      "question": "9. Which element has the chemical symbol 'O'?",
      "answer": "Oxygen",
    },
    {
      "question": "10. Who was the first President of the United States?",
      "answer": "George Washington",
    },
    {"question": "11. What is the capital of Japan?", "answer": "Tokyo"},
    {
      "question": "12. What is the tallest mountain in the world?",
      "answer": "Mount Everest",
    },
    {
      "question": "13. In which country would you find the Great Barrier Reef?",
      "answer": "Australia",
    },
    {
      "question": "14. What is the national animal of Australia?",
      "answer": "Kangaroo",
    },
    {
      "question": "15. Who invented the telephone?",
      "answer": "Alexander Graham Bell",
    },
    {"question": "16. In what year did the Titanic sink?", "answer": "1912"},
    {
      "question": "17. Which city is known as the 'Big Apple'?",
      "answer": "New York City",
    },
    {
      "question": "18. Who developed the theory of relativity?",
      "answer": "Albert Einstein",
    },
    {
      "question": "19. What is the largest ocean on Earth?",
      "answer": "Pacific Ocean",
    },
    {
      "question": "20. What is the largest desert in the world?",
      "answer": "Sahara Desert",
    },
    {
      "question": "21. What is the currency of the United Kingdom?",
      "answer": "Pound Sterling",
    },
    {
      "question": "22. Who is known as the 'Father of Computers'?",
      "answer": "Charles Babbage",
    },
    {
      "question":
          "23. What is the longest-running television show in the U.S.?",
      "answer": "The Simpsons",
    },
    {
      "question": "24. In which country is the Pyramids of Giza located?",
      "answer": "Egypt",
    },
    {
      "question": "25. Who wrote the Harry Potter series?",
      "answer": "J.K. Rowling",
    },
    {
      "question": "26. What is the tallest building in the world?",
      "answer": "Burj Khalifa",
    },
    {
      "question": "27. What is the longest mountain range in the world?",
      "answer": "The Andes",
    },
    {
      "question": "28. In which country did the Olympic Games originate?",
      "answer": "Greece",
    },
    {"question": "29. What is the capital of Canada?", "answer": "Ottawa"},
    {
      "question": "30. Which animal is the largest mammal in the world?",
      "answer": "Blue Whale",
    },
    {
      "question": "31. Who painted the Sistine Chapel ceiling?",
      "answer": "Michelangelo",
    },
    {
      "question": "32. In what year did the first man land on the moon?",
      "answer": "1969",
    },
    {
      "question": "33. What is the fastest land animal in the world?",
      "answer": "Cheetah",
    },
    {
      "question": "34. What does the acronym 'NASA' stand for?",
      "answer": "National Aeronautics and Space Administration",
    },
    {
      "question": "35. Who was the first woman to win a Nobel Prize?",
      "answer": "Marie Curie",
    },
    {
      "question": "36. What is the smallest bone in the human body?",
      "answer": "Stapes (in the ear)",
    },
    {
      "question": "37. What is the national language of Brazil?",
      "answer": "Portuguese",
    },
    {
      "question": "38. What is the most widely spoken language in the world?",
      "answer": "English",
    },
    {
      "question": "39. Which country is known as the 'Land of the Rising Sun'?",
      "answer": "Japan",
    },
    {"question": "40. Who wrote the novel '1984'?", "answer": "George Orwell"},
    {"question": "41. What is the capital of Italy?", "answer": "Rome"},
    {
      "question": "42. Which is the longest river in Asia?",
      "answer": "Yangtze River",
    },
    {"question": "43. Who invented the airplane?", "answer": "Wright Brothers"},
    {"question": "44. What is the capital of Germany?", "answer": "Berlin"},
    {
      "question": "45. In which year did the Berlin Wall fall?",
      "answer": "1989",
    },
    {
      "question": "46. Which country is famous for the Eiffel Tower?",
      "answer": "France",
    },
    {"question": "47. Who invented the lightbulb?", "answer": "Thomas Edison"},
    {"question": "48. What is the currency of Japan?", "answer": "Yen"},
    {
      "question": "49. What is the largest continent by land area?",
      "answer": "Asia",
    },
    {
      "question": "50. Who was the first man to step on the moon?",
      "answer": "Neil Armstrong",
    },
    {
      "question": "51. What is the name of the world’s largest hot desert?",
      "answer": "Sahara Desert",
    },
    {
      "question": "52. What is the capital of the United Kingdom?",
      "answer": "London",
    },
    {
      "question": "53. Which fruit is known as the 'king of fruits'?",
      "answer": "Durian",
    },
    {"question": "54. What is the capital of Australia?", "answer": "Canberra"},
    {
      "question": "55. Which planet is known as the Red Planet?",
      "answer": "Mars",
    },
    {
      "question": "56. Who painted 'The Starry Night'?",
      "answer": "Vincent van Gogh",
    },
    {
      "question": "57. What is the fastest bird in the world?",
      "answer": "Peregrine Falcon",
    },
    {
      "question": "58. Which country is home to the ancient city of Petra?",
      "answer": "Jordan",
    },
    {
      "question": "59. What is the currency of the United States?",
      "answer": "Dollar (USD)",
    },
    {"question": "60. What is the capital of India?", "answer": "New Delhi"},
    {
      "question": "61. Who wrote the play 'Hamlet'?",
      "answer": "William Shakespeare",
    },
    {
      "question": "62. What is the most spoken language in the United States?",
      "answer": "English",
    },
    {
      "question": "63. In which country is Mount Fuji located?",
      "answer": "Japan",
    },
    {
      "question": "64. Who invented the first successful airplane?",
      "answer": "Wright Brothers",
    },
    {
      "question": "65. What is the largest continent by population?",
      "answer": "Asia",
    },
    {"question": "66. What is the capital of Brazil?", "answer": "Brasília"},
    {
      "question": "67. Who discovered penicillin?",
      "answer": "Alexander Fleming",
    },
    {"question": "68. What is the capital of Spain?", "answer": "Madrid"},
    {
      "question":
          "69. Which famous scientist developed the theory of evolution?",
      "answer": "Charles Darwin",
    },
    {
      "question": "70. What is the main ingredient in guacamole?",
      "answer": "Avocado",
    },
    {
      "question": "71. What is the fastest fish in the ocean?",
      "answer": "Black Marlin",
    },
    {
      "question": "72. Who is the author of 'The Great Gatsby'?",
      "answer": "F. Scott Fitzgerald",
    },
    {"question": "73. What is the currency of South Africa?", "answer": "Rand"},
    {
      "question": "74. In which country did the sport of judo originate?",
      "answer": "Japan",
    },
    {
      "question": "75. Who wrote 'The Catcher in the Rye'?",
      "answer": "J.D. Salinger",
    },
    {"question": "76. What is the capital of Russia?", "answer": "Moscow"},
    {
      "question": "77. What is the largest island in the world?",
      "answer": "Greenland",
    },
    {
      "question": "78. Who was the first human to travel into space?",
      "answer": "Yuri Gagarin",
    },
    {"question": "79. What is the capital of Egypt?", "answer": "Cairo"},
    {
      "question": "80. What is the largest country by area?",
      "answer": "Russia",
    },
    {
      "question": "81. What is the national flower of Japan?",
      "answer": "Cherry Blossom",
    },
    {
      "question": "82. Who invented the computer mouse?",
      "answer": "Douglas Engelbart",
    },
    {
      "question": "83. What is the longest river in North America?",
      "answer": "Missouri River",
    },
    {"question": "84. What is the main ingredient in sushi?", "answer": "Rice"},
    {
      "question":
          "85. Who was the first woman to fly solo across the Atlantic Ocean?",
      "answer": "Amelia Earhart",
    },
    {
      "question": "86. What is the tallest statue in the world?",
      "answer": "Statue of Unity",
    },
    {
      "question": "87. In what year was the United Nations founded?",
      "answer": "1945",
    },
    {
      "question": "88. What is the smallest continent by land area?",
      "answer": "Australia",
    },
    {
      "question": "89. Who is known as the 'Queen of Pop'?",
      "answer": "Madonna",
    },
    {"question": "90. What is the capital of Sweden?", "answer": "Stockholm"},
    {
      "question": "91. Which country is the birthplace of the Olympics?",
      "answer": "Greece",
    },
    {
      "question": "92. What is the currency of Switzerland?",
      "answer": "Swiss Franc",
    },
    {
      "question": "93. What animal is known as the 'Ship of the Desert'?",
      "answer": "Camel",
    },
    {
      "question":
          "94. Which famous scientist is known for the laws of motion and gravity?",
      "answer": "Isaac Newton",
    },
    {
      "question": "95. What is the deepest part of the ocean?",
      "answer": "Mariana Trench",
    },
    {
      "question":
          "96. Who was the first female prime minister of the United Kingdom?",
      "answer": "Margaret Thatcher",
    },
    {
      "question": "97. Which country has the most official languages?",
      "answer": "Bolivia",
    },
    {
      "question": "98. What is the smallest planet in our solar system?",
      "answer": "Mercury",
    },
    {
      "question": "99. What is the largest species of shark?",
      "answer": "Whale Shark",
    },
    {"question": "100. What is the capital of South Korea?", "answer": "Seoul"},
  ];

  @override
  void initState() {
    super.initState();

    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _toggleAnswer() {
    setState(() {
      showAnswer = !showAnswer;
    });

    if (showAnswer) {
      _flipController.forward();
    } else {
      _flipController.reverse();
    }
  }

  void _resetFlip() {
    showAnswer = false;
    _flipController.value = 0;
  }

  void _nextCard() {
    if (flashcards.isEmpty) return;

    setState(() {
      currentIndex = (currentIndex + 1) % flashcards.length;
      _resetFlip();
    });
  }

  void _previousCard() {
    if (flashcards.isEmpty) return;

    setState(() {
      currentIndex = (currentIndex - 1 + flashcards.length) % flashcards.length;
      _resetFlip();
    });
  }

  void _navigateToEditor(BuildContext context, {int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FlashcardEditor(
          flashcard: index == null ? null : flashcards[index],
          index: index,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        final newCard = Map<String, String>.from(result);

        if (index == null) {
          flashcards.add(newCard);
          currentIndex = flashcards.length - 1;
        } else {
          flashcards[index] = newCard;
        }

        _resetFlip();
      });
    }
  }

  void _deleteFlashcard() {
    if (flashcards.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text('Delete Flashcard?'),
          content: const Text(
            'Are you sure you want to delete this flashcard?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  flashcards.removeAt(currentIndex);

                  if (flashcards.isEmpty) {
                    currentIndex = 0;
                  } else if (currentIndex >= flashcards.length) {
                    currentIndex = flashcards.length - 1;
                  }

                  _resetFlip();
                });
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasCards = flashcards.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xffF4FBFA),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToEditor(context),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        elevation: 8,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 34),
      ),
      body: Stack(
        children: [
          const _BackgroundDecoration(),
          Column(
            children: [
              const _TopHeader(),
              Expanded(child: hasCards ? _buildQuizBody() : _buildEmptyState()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuizBody() {
    final currentCard = flashcards[currentIndex];

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 100),
      child: Column(
        children: [
          Text(
            'Card ${currentIndex + 1} of ${flashcards.length}',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xff334155),
            ),
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: LinearProgressIndicator(
              minHeight: 7,
              value: (currentIndex + 1) / flashcards.length,
              backgroundColor: Colors.teal.withOpacity(0.13),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.teal),
            ),
          ),

          const SizedBox(height: 32),

          _FlipFlashcard(
            controller: _flipController,
            question: currentCard['question'] ?? '',
            answer: currentCard['answer'] ?? '',
          ),

          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,
            height: 58,
            child: ElevatedButton.icon(
              onPressed: _toggleAnswer,
              icon: Icon(
                showAnswer ? Icons.refresh_rounded : Icons.visibility_rounded,
              ),
              label: Text(
                showAnswer ? 'Hide Answer' : 'Show Answer',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: Colors.teal.withOpacity(0.35),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: _SmallActionButton(
                  icon: Icons.edit_outlined,
                  label: 'Edit',
                  color: Colors.teal,
                  onTap: () => _navigateToEditor(context, index: currentIndex),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _SmallActionButton(
                  icon: Icons.delete_outline_rounded,
                  label: 'Delete',
                  color: Colors.red,
                  onTap: _deleteFlashcard,
                ),
              ),
            ],
          ),

          const SizedBox(height: 26),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _previousCard,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 17),
                  label: const Text('Previous'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.teal.shade700,
                    side: BorderSide(color: Colors.teal.withOpacity(0.35)),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _nextCard,
                  icon: const Icon(Icons.arrow_forward_ios_rounded, size: 17),
                  label: const Text('Next'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0F766E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 105,
              width: 105,
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.style_rounded,
                size: 52,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Flashcards Yet',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: Color(0xff1E293B),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Add your first flashcard and start learning beautifully.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _navigateToEditor(context),
              icon: const Icon(Icons.add),
              label: const Text('Add Flashcard'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopHeader extends StatelessWidget {
  const _TopHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 155,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff00897B), Color(0xff00A6A6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Row(
            children: [
              _HeaderIcon(icon: Icons.menu_rounded, onTap: () {}),
              const Expanded(
                child: Text(
                  'Flashcard Quiz',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              _HeaderIcon(icon: Icons.bar_chart_rounded, onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        height: 44,
        width: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.16),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: Colors.white, size: 27),
      ),
    );
  }
}

class _FlipFlashcard extends StatelessWidget {
  final AnimationController controller;
  final String question;
  final String answer;

  const _FlipFlashcard({
    required this.controller,
    required this.question,
    required this.answer,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final angle = controller.value * math.pi;
        final isBack = angle > math.pi / 2;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle),
          child: isBack
              ? Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.rotationY(math.pi),
                  child: _FlashcardFace(
                    title: 'Answer',
                    text: answer,
                    icon: Icons.check_rounded,
                    isAnswer: true,
                  ),
                )
              : _FlashcardFace(
                  title: 'Question',
                  text: question,
                  icon: Icons.question_mark_rounded,
                  isAnswer: false,
                ),
        );
      },
    );
  }
}

class _FlashcardFace extends StatelessWidget {
  final String title;
  final String text;
  final IconData icon;
  final bool isAnswer;

  const _FlashcardFace({
    required this.title,
    required this.text,
    required this.icon,
    required this.isAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 330,
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withOpacity(0.16),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
        border: Border.all(color: Colors.teal.withOpacity(0.08)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -6,
            right: -4,
            child: _DotPattern(color: Colors.teal.withOpacity(0.10)),
          ),
          Positioned(
            bottom: -4,
            left: -4,
            child: _DotPattern(color: Colors.teal.withOpacity(0.08)),
          ),

          if (isAnswer)
            Positioned(
              right: 0,
              top: 0,
              child: Column(
                children: [
                  Icon(
                    Icons.autorenew_rounded,
                    color: Colors.teal.shade700,
                    size: 28,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Flipped',
                    style: TextStyle(
                      color: Colors.teal.shade700,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 62,
                  width: 62,
                  decoration: BoxDecoration(
                    color: Colors.teal.withOpacity(0.10),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.teal.withOpacity(0.10)),
                  ),
                  child: Icon(icon, color: Colors.teal.shade700, size: 34),
                ),

                const SizedBox(height: 14),

                Text(
                  title,
                  style: TextStyle(
                    color: Colors.teal.shade700,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 34),

                Text(
                  text.trim(),
                  textAlign: TextAlign.center,
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isAnswer
                        ? Colors.teal.shade800
                        : const Color(0xff1E293B),
                    fontSize: isAnswer ? 40 : 28,
                    fontWeight: FontWeight.w900,
                    height: 1.25,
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

class _SmallActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _SmallActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      elevation: 5,
      shadowColor: color.withOpacity(0.12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: color.withOpacity(0.12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 23),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DotPattern extends StatelessWidget {
  final Color color;

  const _DotPattern({required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 78,
      width: 78,
      child: Wrap(
        spacing: 7,
        runSpacing: 7,
        children: List.generate(
          64,
          (index) => Container(
            height: 4,
            width: 4,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}

class _BackgroundDecoration extends StatelessWidget {
  const _BackgroundDecoration();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 130,
          right: -70,
          child: Container(
            height: 190,
            width: 190,
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.06),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          bottom: 70,
          left: -85,
          child: Container(
            height: 210,
            width: 210,
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.07),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
