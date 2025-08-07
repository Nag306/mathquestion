// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class QuizPage extends StatefulWidget {
//   @override
//   _QuizPageState createState() => _QuizPageState();
// }

// class _QuizPageState extends State<QuizPage> {
//   List<Map<String, dynamic>> questions = [];
//   int selectedOptionIndex = -1;
//   int currentQuestion = 0;
//  int currentQuestionIndex = 0;

//   Future<void> fetchData() async {
//     const url = 'https://script.google.com/macros/s/AKfycbwvE9Rc0YWTDxY-urn8y8vLZduwgJme2sKIwY5RRhAJfzs29Y3uUeULfb-MkOVkv74IlQ/exec'; // 🔁 Use same script URL
//     final response = await http.get(Uri.parse(url));
//     if (response.statusCode == 200) {
//       final List data = jsonDecode(response.body);
//       setState(() {
//         questions = data.cast<Map<String, dynamic>>();
//       });
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchData();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (questions.isEmpty) {
//       return Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     final q = questions[currentQuestionIndex];

//     return Scaffold(
//       appBar: AppBar(title: Text("Quiz")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ListView(
//           children: [
//             Text("Q: ${q['question']}",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             SizedBox(height: 10),
//             Text("i. ${q['i']}"),
//             Text("ii. ${q['ii']}"),
//             Text("iii. ${q['iii']}"),
//             Text("iv. ${q['iv']}"),
//             SizedBox(height: 20),
//             ...['A', 'B', 'C', 'D'].map((opt) {
//               final optKey = 'option$opt';
//               return RadioListTile(
//                 title: Text("$opt. ${q[optKey]}"),
//                 value: opt,
//                 groupValue: selectedOptionIndex == -1 ? null : ['A', 'B', 'C', 'D'][selectedOptionIndex],
//                 onChanged: (value) {
//                   setState(() {
//                     selectedOptionIndex = ['A', 'B', 'C', 'D'].indexOf(value!);
//                   });
//                 },
//               );
//             }),
//             ElevatedButton(
//               onPressed: () {
//                 final correct = q['correctAnswer'];
//                 final chosen = ['A', 'B', 'C', 'D'][selectedOptionIndex];
//                 final result = (chosen == correct)
//                     ? "Correct ✅"
//                     : "Wrong ❌ (Answer: $correct)";
//                 showDialog(
//                     context: context,
//                     builder: (_) => AlertDialog(
//                           content: Text(result),
//                           actions: [
//                             TextButton(
//                                 onPressed: () => Navigator.pop(context),
//                                 child: Text("OK"))
//                           ],
//                         ));
//               },
//               child: Text("Submit Answer"),
//             ),
//             SizedBox(height: 12,),
//             if (currentQuestionIndex < questions.length - 1)
//   ElevatedButton(
//     onPressed: () {
//       setState(() {
//         selectedOptionIndex = -1;
//         currentQuestionIndex++;
//       });
//     },
//     child: Text("Next Question"),
//   )
// else
//   Text("End of quiz 🎉", style: TextStyle(fontSize: 18))

//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Map<String, dynamic>> questions = [];
  int selectedOptionIndex = -1;
  int currentQuestionIndex = 0;
  int score = 0;

  Future<void> fetchData() async {
    const url = 'https://script.google.com/macros/s/AKfycbzdBzdNweyRowkEE2_Ks5Is1NQs_HR3McIDOGExyYh5YmaM6MPmscO_Izy96x2400rscg/exec';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      setState(() {
        questions = data.cast<Map<String, dynamic>>();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Widget buildImage(String path) {
    if (path == null || path.isEmpty) return SizedBox.shrink();
    if (path.startsWith('http')) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Image.network(path, height: 150, errorBuilder: (_, __, ___) => Text("Image not found")),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Image.asset(path, height: 150, errorBuilder: (_, __, ___) => Text("Image not found")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text("Quiz")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final q = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: Text("Quiz")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Question ${currentQuestionIndex + 1}/${questions.length}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Math.tex(
              q['question'] ?? '',
              textStyle: TextStyle(fontSize: 18),
            ),
            buildImage(q['image'] ?? ''),
            SizedBox(height: 10),
            if (q['i'] != null && q['i'].toString().trim().isNotEmpty) Text("i. ${q['i']}"),
            if (q['ii'] != null && q['ii'].toString().trim().isNotEmpty) Text("ii. ${q['ii']}"),
            if (q['iii'] != null && q['iii'].toString().trim().isNotEmpty) Text("iii. ${q['iii']}"),
            if (q['iv'] != null && q['iv'].toString().trim().isNotEmpty) Text("iv. ${q['iv']}"),
            SizedBox(height: 20),

            ...['A', 'B', 'C', 'D'].asMap().entries.map((entry) {
              final index = entry.key;
              final label = entry.value;
              return Card(
                child: RadioListTile<int>(
                  title: Text("$label. ${q['option$label']}"),
                  value: index,
                  groupValue: selectedOptionIndex,
                  onChanged: (val) {
                    setState(() {
                      selectedOptionIndex = val!;
                    });
                  },
                ),
              );
            }).toList(),

            SizedBox(height: 16),
            ElevatedButton(
              onPressed: selectedOptionIndex == -1
                  ? null
                  : () {
                      final correctAnswer = q['correctAnswer'];
                      final selected = ['A', 'B', 'C', 'D'][selectedOptionIndex];
                      final isCorrect = selected == correctAnswer;

                      if (isCorrect) score++;

                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text(isCorrect ? "Correct ✅" : "Wrong ❌"),
                          content: Text("Correct Answer: $correctAnswer"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            )
                          ],
                        ),
                      );
                    },
              child: Text("Submit Answer"),
            ),
            SizedBox(height: 16),

            if (currentQuestionIndex < questions.length - 1)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    selectedOptionIndex = -1;
                    currentQuestionIndex++;
                  });
                },
                child: Text("Next Question"),
              )
            else
              Column(
                children: [
                  Text("🎉 Quiz Completed!", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Banner(
                    message: "Score: $score / ${questions.length}",
                    location: BannerLocation.topEnd,
                    color: Colors.green,
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }
}
