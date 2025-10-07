import 'dart:math';
import 'package:flutter/material.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  QuizPageState createState() => QuizPageState();
}

class QuizPageState extends State<QuizPage> {
  List<Map<String, dynamic>> selectedQuestions = [];
  int currentQuestionIndex = 0;
  String selectedOption = ''; // To track the selected option
  int score = 0; // To track the score

  // Define all the questions
  final List<Map<String, dynamic>> allQuestions = [
    {
      'question': 'Who was the founder of the Maurya Empire?',
      'options': ['Chandragupta Maurya', 'Ashoka the Great', 'Bindusara', 'Kanishka'],
      'answer': 'Chandragupta Maurya'
    },
    {
      'question': 'Which of the following texts is a work of ancient Indian literature?',
      'options': ['Mahabharata', 'Ramayana', 'Vedas', 'All of the above'],
      'answer': 'All of the above'
    },
    {
      'question': 'Where was the Indus Valley Civilization primarily located?',
      'options': ['Gujarat', 'Punjab', 'Sindh', 'Bengal'],
      'answer': 'Sindh'
    },
    {
      'question': 'Who was the author of the \'Arthashastra\'?',
      'options': ['Chanakya', 'Kautilya', 'Kalidasa', 'Vyasa'],
      'answer': 'Kautilya'
    },
    {
      'question': 'Which Mughal emperor built the Taj Mahal?',
      'options': ['Akbar', 'Shah Jahan', 'Aurangzeb', 'Babur'],
      'answer': 'Shah Jahan'
    },
    {
      'question': 'The Battle of Panipat (1526) was fought between the Mughal Empire and which kingdom?',
      'options': ['Rajputana', 'Sultanate of Delhi', 'Lodi Dynasty', 'Maratha Empire'],
      'answer': 'Lodi Dynasty'
    },
    {
      'question': 'Who was the leader of the first Indian war of independence in 1857?',
      'options': ['Rani Lakshmibai', 'Mangal Pandey', 'Bahadur Shah Zafar', 'Tatya Tope'],
      'answer': 'Mangal Pandey'
    },
    {
      'question': 'Which event led to the Jallianwala Bagh massacre?',
      'options': ['Protest against the Rowlatt Act', 'Quit India Movement', 'Simon Commission protest', 'Khilafat Movement'],
      'answer': 'Protest against the Rowlatt Act'
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectRandomQuestions();
  }

  void _selectRandomQuestions() {
    final random = Random();
    final randomQuestions = List<Map<String, dynamic>>.from(allQuestions);
    randomQuestions.shuffle(random);
    setState(() {
      selectedQuestions = randomQuestions.take(5).toList(); // Take 5 random questions
    });
  }

  void _checkAnswer(String selected) {
    // Check if the selected option is correct
    if (selected == selectedQuestions[currentQuestionIndex]['answer']) {
      setState(() {
        score++; // Increment score for correct answer
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Check if we have loaded the questions
    if (selectedQuestions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    // Build the quiz UI
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              selectedQuestions[currentQuestionIndex]['question'],
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ..._buildOptions(),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: currentQuestionIndex > 0
                      ? () {
                          setState(() {
                            currentQuestionIndex--;
                          });
                        }
                      : null,
                  child: const Text('Back'),
                ),
                ElevatedButton(
                  onPressed: currentQuestionIndex < selectedQuestions.length - 1
                      ? () {
                          setState(() {
                            currentQuestionIndex++;
                          });
                        }
                      : null,
                  child: const Text('Next'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (currentQuestionIndex < selectedQuestions.length - 1) {
                        currentQuestionIndex++;
                      } else {
                        // Optionally: finish quiz
                      }
                    });
                  },
                  child: const Text('Skip'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            currentQuestionIndex == selectedQuestions.length - 1
                ? ElevatedButton(
                    onPressed: () {
                      // Finish the quiz
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text('Quiz Finished'),
                            content: Text('Your score is: $score/${selectedQuestions.length}'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('Close'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: const Text('Finish'),
                  )
                : Container(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOptions() {
    // Build the options (Checkbox or Buttons for selection)
    return selectedQuestions[currentQuestionIndex]['options']
        .map<Widget>((option) {
      bool isSelected = option == selectedOption;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              selectedOption = isSelected ? '' : option; // Deselect if same option is clicked
              _checkAnswer(option); // Check answer immediately after selection
            });
          },
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(200, 50),
            backgroundColor: isSelected ? Colors.green : Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(option),
        ),
      );
    }).toList();
  }
}
