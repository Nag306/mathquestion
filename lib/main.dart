// import 'package:flutter/material.dart';
// import 'package:mathquestion/Question_Input_Page.dart';
// import 'quiz_page.dart';

// void main() {
//  runApp(MaterialApp(
//   title: 'Quiz App',
//   debugShowCheckedModeBanner: false,
//   theme: ThemeData(
//     primarySwatch: Colors.indigo,
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//         textStyle: TextStyle(fontSize: 18),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//       ),
//     ),
//   ),
//   home: HomeScreen(),
// ));
// }

// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Quiz Menu')),
//       body: Center(
//   child: Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//       ElevatedButton(
//         child: Text("Teacher: Input Question"),
//         onPressed: () => Navigator.push(
//             context, MaterialPageRoute(builder: (_) => InputPage())),
//       ),
//       SizedBox(height: 20), // 👈 spacing between buttons
//       ElevatedButton(
//         child: Text("Student: Take Quiz"),
//         onPressed: () => Navigator.push(
//             context, MaterialPageRoute(builder: (_) => QuizPage())),
//       ),
//     ],
//   ),
// ),

//     );
//   }
// }
import 'package:flutter/material.dart';
import 'Question_Input_Page.dart';
import 'quiz_page.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xF1F5FBFF), // light background
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text('Zoology Quiz',style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.question_mark_outlined, size: 60, color: Colors.deepPurple),
            SizedBox(height: 20),
            Text(
              'Welcome to the Zoology Quiz App',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
              ),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => InputPage()));
              },
              child: Text('Add Questions (Teacher)',
                  style: TextStyle(fontSize: 16,color: Colors.white)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
              ),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => QuizPage()));
              },
              child:
                  Text('Start Quiz (Student)', style: TextStyle(fontSize: 16,color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
