import 'package:flutter/material.dart';
import 'flashcard_editor.dart'; // Importing the editor file

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.teal,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ), // Set colorScheme
        textTheme: TextTheme(
          bodyLarge: TextStyle(
            color: Colors.black,
            fontFamily: 'Roboto',
          ), // Updated Text style
        ),
      ),
      home: FlashcardView(),
    );
  }
}

class FlashcardView extends StatefulWidget {
  @override
  _FlashcardViewState createState() => _FlashcardViewState();
}

class _FlashcardViewState extends State<FlashcardView> {
  int currentIndex = 0;
  bool showAnswer = false;

  List<Map<String, String>> flashcards = [
    {"question": " What is the capital of France?", "answer": "Paris"},
    {
      "question": " Who wrote 'Romeo and Juliet'?",
      "answer": "William Shakespeare",
    },
    {
      "question": " What is the largest planet in our solar system?",
      "answer": "Jupiter",
    },
    {"question": " In which year did World War II end?", "answer": "1945"},
    {"question": " Who painted the Mona Lisa?", "answer": "Leonardo da Vinci"},
    {
      "question": " What is the smallest country in the world?",
      "answer": "Vatican City",
    },
    {"question": " Who discovered gravity?", "answer": "Isaac Newton"},
    {
      "question": " What is the longest river in the world?",
      "answer": "The Nile River",
    },
    {
      "question": " Which element has the chemical symbol 'O'?",
      "answer": "Oxygen",
    },
    {
      "question": " Who was the first President of the United States?",
      "answer": "George Washington",
    },
    {"question": " What is the capital of Japan?", "answer": "Tokyo"},
    {
      "question": " What is the tallest mountain in the world?",
      "answer": "Mount Everest",
    },
    {
      "question": " In which country would you find the Great Barrier Reef?",
      "answer": "Australia",
    },
    {
      "question": " What is the national animal of Australia?",
      "answer": "Kangaroo",
    },
    {
      "question": " Who invented the telephone?",
      "answer": "Alexander Graham Bell",
    },
    {"question": " In what year did the Titanic sink?", "answer": "1912"},
    {
      "question": " Which city is known as the 'Big Apple'?",
      "answer": "New York City",
    },
    {
      "question": " Who developed the theory of relativity?",
      "answer": "Albert Einstein",
    },
    {
      "question": " What is the largest ocean on Earth?",
      "answer": "Pacific Ocean",
    },
    {
      "question": " What is the largest desert in the world?",
      "answer": "Sahara Desert",
    },
    {
      "question": " What is the currency of the United Kingdom?",
      "answer": "Pound Sterling",
    },
    {
      "question": " Who is known as the 'Father of Computers'?",
      "answer": "Charles Babbage",
    },
    {
      "question": " What is the longest-running television show in the U.S.?",
      "answer": "The Simpsons",
    },
    {
      "question": " In which country is the Pyramids of Giza located?",
      "answer": "Egypt",
    },
    {
      "question": " Who wrote the Harry Potter series?",
      "answer": "J.K. Rowling",
    },
    {
      "question": " What is the tallest building in the world?",
      "answer": "Burj Khalifa",
    },
    {
      "question": " What is the longest mountain range in the world?",
      "answer": "The Andes",
    },
    {
      "question": " In which country did the Olympic Games originate?",
      "answer": "Greece",
    },
    {"question": " What is the capital of Canada?", "answer": "Ottawa"},
    {
      "question": " Which animal is the largest mammal in the world?",
      "answer": "Blue Whale",
    },
    {
      "question": " Who painted the Sistine Chapel ceiling?",
      "answer": "Michelangelo",
    },
    {
      "question": " In what year did the first man land on the moon?",
      "answer": "1969",
    },
    {
      "question": " What is the fastest land animal in the world?",
      "answer": "Cheetah",
    },
    {
      "question": " What does the acronym 'NASA' stand for?",
      "answer": "National Aeronautics and Space Administration",
    },
    {
      "question": " Who was the first woman to win a Nobel Prize?",
      "answer": "Marie Curie",
    },
    {
      "question": " What is the smallest bone in the human body?",
      "answer": "Stapes (in the ear)",
    },
    {
      "question": " What is the national language of Brazil?",
      "answer": "Portuguese",
    },
    {
      "question": " What is the most widely spoken language in the world?",
      "answer": "English",
    },
    {
      "question": " Which country is known as the 'Land of the Rising Sun'?",
      "answer": "Japan",
    },
    {"question": " Who wrote the novel '1984'?", "answer": "George Orwell"},
    {"question": " What is the capital of Italy?", "answer": "Rome"},
    {
      "question": " Which is the longest river in Asia?",
      "answer": "Yangtze River",
    },
    {"question": " Who invented the airplane?", "answer": "Wright Brothers"},
    {"question": " What is the capital of Germany?", "answer": "Berlin"},
    {"question": " In which year did the Berlin Wall fall?", "answer": "1989"},
    {
      "question": " Which country is famous for the Eiffel Tower?",
      "answer": "France",
    },
    {"question": " Who invented the lightbulb?", "answer": "Thomas Edison"},
    {"question": " What is the currency of Japan?", "answer": "Yen"},
    {
      "question": " What is the largest continent by land area?",
      "answer": "Asia",
    },
    {
      "question": " Who was the first man to step on the moon?",
      "answer": "Neil Armstrong",
    },
    {
      "question": " What is the name of the world’s largest hot desert?",
      "answer": "Sahara Desert",
    },
    {
      "question": " What is the capital of the United Kingdom?",
      "answer": "London",
    },
    {
      "question": " Which fruit is known as the 'king of fruits'?",
      "answer": "Durian",
    },
    {"question": " What is the capital of Australia?", "answer": "Canberra"},
    {"question": " Which planet is known as the Red Planet?", "answer": "Mars"},
    {
      "question": " Who painted 'The Starry Night'?",
      "answer": "Vincent van Gogh",
    },
    {
      "question": " What is the fastest bird in the world?",
      "answer": "Peregrine Falcon",
    },
    {
      "question": " Which country is home to the ancient city of Petra?",
      "answer": "Jordan",
    },
    {
      "question": " What is the currency of the United States?",
      "answer": "Dollar (USD)",
    },
    {"question": " What is the capital of India?", "answer": "New Delhi"},
    {
      "question": " Who wrote the play 'Hamlet'?",
      "answer": "William Shakespeare",
    },
    {
      "question": " What is the most spoken language in the United States?",
      "answer": "English",
    },
    {"question": " In which country is Mount Fuji located?", "answer": "Japan"},
    {
      "question": " Who invented the first successful airplane?",
      "answer": "Wright Brothers",
    },
    {
      "question": " What is the largest continent by population?",
      "answer": "Asia",
    },
    {"question": " What is the capital of Brazil?", "answer": "Brasília"},
    {"question": " Who discovered penicillin?", "answer": "Alexander Fleming"},
    {"question": " What is the capital of Spain?", "answer": "Madrid"},
    {
      "question": " Which famous scientist developed the theory of evolution?",
      "answer": "Charles Darwin",
    },
    {
      "question": " What is the main ingredient in guacamole?",
      "answer": "Avocado",
    },
    {
      "question": " What is the fastest fish in the ocean?",
      "answer": "Black Marlin",
    },
    {
      "question": " Who is the author of 'The Great Gatsby'?",
      "answer": "F. Scott Fitzgerald",
    },
    {"question": " What is the currency of South Africa?", "answer": "Rand"},
    {
      "question": " In which country did the sport of judo originate?",
      "answer": "Japan",
    },
    {
      "question": " Who wrote 'The Catcher in the Rye'?",
      "answer": "J.D. Salinger",
    },
    {"question": " What is the capital of Russia?", "answer": "Moscow"},
    {
      "question": " What is the largest island in the world?",
      "answer": "Greenland",
    },
    {
      "question": " Who was the first human to travel into space?",
      "answer": "Yuri Gagarin",
    },
    {"question": " What is the capital of Egypt?", "answer": "Cairo"},
    {"question": " What is the largest country by area?", "answer": "Russia"},
    {
      "question": " What is the national flower of Japan?",
      "answer": "Cherry Blossom",
    },
    {
      "question": " Who invented the computer mouse?",
      "answer": "Douglas Engelbart",
    },
    {
      "question": " What is the longest river in North America?",
      "answer": "Missouri River",
    },
    {"question": " What is the main ingredient in sushi?", "answer": "Rice"},
    {
      "question":
          " Who was the first woman to fly solo across the Atlantic Ocean?",
      "answer": "Amelia Earhart",
    },
    {
      "question": " What is the tallest statue in the world?",
      "answer": "Statue of Unity",
    },
    {
      "question": " In what year was the United Nations founded?",
      "answer": "1945",
    },
    {
      "question": " What is the smallest continent by land area?",
      "answer": "Australia",
    },
    {"question": " Who is known as the 'Queen of Pop'?", "answer": "Madonna"},
    {"question": " What is the capital of Sweden?", "answer": "Stockholm"},
    {
      "question": " Which country is the birthplace of the Olympics?",
      "answer": "Greece",
    },
    {
      "question": " What is the currency of Switzerland?",
      "answer": "Swiss Franc",
    },
    {
      "question": " What animal is known as the 'Ship of the Desert'?",
      "answer": "Camel",
    },
    {
      "question":
          " Which famous scientist is known for the laws of motion and gravity?",
      "answer": "Isaac Newton",
    },
    {
      "question": " What is the deepest part of the ocean?",
      "answer": "Mariana Trench",
    },
    {
      "question":
          " Who was the first female prime minister of the United Kingdom?",
      "answer": "Margaret Thatcher",
    },
    {
      "question": " Which country has the most official languages?",
      "answer": "Bolivia",
    },
    {
      "question": " What is the smallest planet in our solar system?",
      "answer": "Mercury",
    },
    {
      "question": " What is the largest species of shark?",
      "answer": "Whale Shark",
    },
    {"question": " What is the capital of South Korea?", "answer": "Seoul"},
  ];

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
        if (index == null) {
          // Add the new flashcard at the correct index
          flashcards.add(result);
          currentIndex =
              flashcards.length -
              1; // Set currentIndex to the new flashcard's position
        } else {
          flashcards[index] = result; // Edit existing flashcard
        }
      });
    }
  }

  void _deleteFlashcard() {
    setState(() {
      flashcards.removeAt(currentIndex);
      currentIndex = currentIndex > 0 ? currentIndex - 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Flashcard Quiz App',
          style: TextStyle(color: Colors.white), // Make the title text white
        ),
        centerTitle: true,
        backgroundColor: Colors.teal, // Custom color for app bar
        elevation: 4, // Slight elevation for a material effect
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Flashcard number and question
            Text(
              '${currentIndex + 1}. ${flashcards[currentIndex]['question']!}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            // Show answer in green if answer is shown
            if (showAnswer)
              Text(
                flashcards[currentIndex]['answer']!,
                style: TextStyle(
                  fontSize: 20,
                  color: const Color.fromARGB(255, 1, 77, 5),
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            SizedBox(height: 30),
            // Button to show/hide answer with custom styling
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  showAnswer = !showAnswer;
                });
              },
              icon: Icon(Icons.visibility),
              label: Text(showAnswer ? 'Hide Answer' : 'Show Answer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // Rounded corners
                ),
              ),
            ),
            SizedBox(height: 20),
            // Add New Flashcard button
            ElevatedButton.icon(
              onPressed: () => _navigateToEditor(context),
              icon: Icon(Icons.add),
              label: Text('Add New Flashcard'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // Rounded corners
                ),
              ),
            ),
            SizedBox(
              height: 50,
            ), // Increased gap between Add and Delete buttons
            // Delete Flashcard Button
            ElevatedButton.icon(
              onPressed: _deleteFlashcard,
              icon: Icon(Icons.delete_forever),
              label: Text('Delete Flashcard'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, // Red for delete button
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ), // Space between Delete Flashcard and Next/Previous buttons
            // Edit Flashcard Button
            ElevatedButton.icon(
              onPressed: () => _navigateToEditor(context, index: currentIndex),
              icon: Icon(Icons.edit),
              label: Text('Edit Flashcard'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Blue for edit button
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ), // Space between Edit and Next/Previous buttons
            // Previous and Next buttons placed directly inside the body
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      currentIndex =
                          (currentIndex - 1 + flashcards.length) %
                          flashcards.length;
                      showAnswer = false;
                    });
                  },
                  child: Text('Previous'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      currentIndex = (currentIndex + 1) % flashcards.length;
                      showAnswer = false;
                    });
                  },
                  child: Text('Next'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
