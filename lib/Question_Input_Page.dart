
// // import 'package:flutter/material.dart';
// // import 'package:flutter_math_fork/flutter_math.dart';
// // import 'package:http/http.dart' as http;
// // import 'dart:convert';


// // class InputPage extends StatefulWidget {
// //   @override
// //   _InputPageState createState() => _InputPageState();
// // }

// // class _InputPageState extends State<InputPage> {
// //   final _formKey = GlobalKey<FormState>();
// //   final Map<String, TextEditingController> controllers = {
// //     'Question': TextEditingController(),
// //     'Image URL (optional)': TextEditingController(),
// //     'i (optional)': TextEditingController(),
// //     'ii (optional)': TextEditingController(),
// //     'iii (optional)': TextEditingController(),
// //     'iv (optional)': TextEditingController(),
// //     'Option A': TextEditingController(),
// //     'Option B': TextEditingController(),
// //     'Option C': TextEditingController(),
// //     'Option D': TextEditingController(),
// //   };

// //   int? correctAnswerIndex;
// //   String selectedSubject = 'Math';
// //   final List<String> subjects = ['Math', 'Zoology', 'Botany'];

// //   // Future<void> submitToSheet() async {
// //   //   const url ='https://script.google.com/macros/s/AKfycbyleIVwnLZA_Tv0uNdmmmYpOe5lsA2N_CVnSVttfJ6IKEt8p1pQP4XlEh_B0WLqd0IitA/exec';
// //   //   final Map<String, String> data = {
// //   //     for (var entry in controllers.entries) entry.key: entry.value.text,
// //   //     'CorrectAnswerIndex': correctAnswerIndex.toString(),
// //   //     'Subject': selectedSubject,
// //   //   };

// //   //   final response = await http.post(
// //   //     Uri.parse(url),
// //   //     headers: {"Content-Type": "application/json"},
// //   //     body: jsonEncode(data),
// //   //   );

// //   //   if (response.statusCode == 200) {
// //   //     ScaffoldMessenger.of(context).showSnackBar(
// //   //       SnackBar(content: Text("Submitted successfully!")),
// //   //     );
// //   //     controllers.values.forEach((controller) => controller.clear());
// //   //     setState(() => correctAnswerIndex = null);
// //   //   } else {
// //   //     ScaffoldMessenger.of(context).showSnackBar(
// //   //       SnackBar(content: Text("Error: ${response.statusCode}")),
// //   //     );
// //   //   }
// //   // }
// // // Future<void> submitToSheet() async {
// // //   final url = Uri.parse("https://script.google.com/macros/s/AKfycbzdBzdNweyRowkEE2_Ks5Is1NQs_HR3McIDOGExyYh5YmaM6MPmscO_Izy96x2400rscg/exec");

// // //   final response = await http.post(url, body: {
// // //     'question': r'\frac{dy}{dx} = x + y',
// // //     'image': 'https://your_image_url.png', // or leave empty ''
// // //     'i': 'Sub 1',
// // //     'ii': 'Sub 2',
// // //     'iii': '',
// // //     'iv': '',
// // //     'optionA': 'x + y',
// // //     'optionB': 'x - y',
// // //     'optionC': 'x * y',
// // //     'optionD': 'x / y',
// // //     'correctAnswer': '0',
// // //   });

// // //   print('Server response: ${response.body}');
// // // }

// // Future<void> submitToSheet() async {
// //   const url = 'https://script.google.com/macros/s/AKfycbyleIVwnLZA_Tv0uNdmmmYpOe5lsA2N_CVnSVttfJ6IKEt8p1pQP4XlEh_B0WLqd0IitA/exec';

// //   final Map<String, String> data = {
// //     'question': controllers['question']?.text ?? '',
// //     'image': controllers['image']?.text ?? '',
// //     'i': controllers['i']?.text ?? '',
// //     'ii': controllers['ii']?.text ?? '',
// //     'iii': controllers['iii']?.text ?? '',
// //     'iv': controllers['iv']?.text ?? '',
// //     'optionA': controllers['optionA']?.text ?? '',
// //     'optionB': controllers['optionB']?.text ?? '',
// //     'optionC': controllers['optionC']?.text ?? '',
// //     'optionD': controllers['optionD']?.text ?? '',
// //     'correctAnswer': correctAnswerIndex?.toString() ?? '',
// //   };

// //   try {
// //     final response = await http.post(
// //       Uri.parse(url),
// //       body: data, // Plain form-data (not JSON)
// //     );

// //     if (response.statusCode == 200) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Submitted successfully!")),
// //       );
// //       controllers.values.forEach((controller) => controller.clear());
// //       setState(() => correctAnswerIndex = null);
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text("Error: ${response.statusCode}")),
// //       );
// //     }
// //   } catch (e) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(content: Text("Exception: $e")),
// //     );
// //   }
// // }

// //   Widget buildTextField(String label, {bool required = true}) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 6.0),
// //       child: TextFormField(
// //         controller: controllers[label]!,
// //         decoration: InputDecoration(
// //           labelText: label,
// //           border: OutlineInputBorder(),
// //         ),
// //         validator: (value) {
// //           if (!required || label.contains('(optional)')) return null;
// //           return value == null || value.isEmpty ? 'Enter $label' : null;
// //         },
// //       ),
// //     );
// //   }

// //   Widget buildLatexPreview(String tex) {
// //     try {
// //       return Math.tex(
// //         tex,
// //         mathStyle: MathStyle.text,
// //         textStyle: const TextStyle(fontSize: 16),
// //       );
// //     } catch (e) {
// //       return Text(tex);
// //     }
// //   }

// //  Widget buildImagePreview(String path) {
// //   if (path.isEmpty) return SizedBox.shrink();

// //   if (path.startsWith('http')) {
// //     // Network image
// //     return Padding(
// //       padding: const EdgeInsets.only(top: 10),
// //       child: Image.network(
// //         path,
// //         height: 150,
// //         errorBuilder: (_, __, ___) => Text("Image not found (network)"),
// //       ),
// //     );
// //   } else {
// //     // Asset image
// //     return Padding(
// //       padding: const EdgeInsets.only(top: 10),
// //       child: Image.asset(
// //         path,
// //         height: 150,
// //         errorBuilder: (_, __, ___) => Text("Image not found (asset)"),
// //       ),
// //     );
// //   }
// // }


// //   @override
// //   Widget build(BuildContext context) {
// //     final optionLabels = ['Option A', 'Option B', 'Option C', 'Option D'];

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Add Quiz Question', style: TextStyle(color: Colors.white)),
// //         backgroundColor: Colors.purple[700],
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.stretch,
// //             children: [
// //               Card(
// //                 elevation: 3,
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(12.0),
// //                   child: DropdownButtonFormField<String>(
// //                     decoration: InputDecoration(
// //                       labelText: "Subject",
// //                       border: OutlineInputBorder(),
// //                     ),
// //                     value: selectedSubject,
// //                     items: subjects
// //                         .map((subj) => DropdownMenuItem(
// //                               value: subj,
// //                               child: Text(subj),
// //                             ))
// //                         .toList(),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         selectedSubject = value!;
// //                       });
// //                     },
// //                   ),
// //                 ),
// //               ),

// //               Card(
// //                 elevation: 3,
// //                 margin: const EdgeInsets.symmetric(vertical: 10),
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(12.0),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       buildTextField('Question'),
// //                       const SizedBox(height: 6),
// //                       buildTextField('Image URL (optional)', required: false),
// //                       const SizedBox(height: 12),
// //                       Text("Preview:"),
// //                       const SizedBox(height: 6),
// //                       buildLatexPreview(controllers['Question']!.text),
// //                       buildImagePreview(controllers['Image URL (optional)']!.text),
// //                       const SizedBox(height: 10),
// //                       buildTextField('i (optional)', required: false),
// //                       buildTextField('ii (optional)', required: false),
// //                       buildTextField('iii (optional)', required: false),
// //                       buildTextField('iv (optional)', required: false),
// //                     ],
// //                   ),
// //                 ),
// //               ),

// //               Card(
// //                 elevation: 3,
// //                 margin: const EdgeInsets.only(bottom: 10),
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(12.0),
// //                   child: Column(
// //                     children: optionLabels
// //                         .map((label) => buildTextField(label))
// //                         .toList(),
// //                   ),
// //                 ),
// //               ),

// //               Card(
// //                 elevation: 3,
// //                 child: Padding(
// //                   padding: const EdgeInsets.all(12.0),
// //                   child: DropdownButtonFormField<int>(
// //                     decoration: InputDecoration(
// //                       labelText: "Correct Answer",
// //                       border: OutlineInputBorder(),
// //                     ),
// //                     value: correctAnswerIndex,
// //                     items: List.generate(4, (index) {
// //                       return DropdownMenuItem(
// //                         value: index,
// //                         child: Text(optionLabels[index]),
// //                       );
// //                     }),
// //                     onChanged: (value) {
// //                       setState(() {
// //                         correctAnswerIndex = value;
// //                       });
// //                     },
// //                     validator: (value) =>
// //                         value == null ? 'Select correct answer' : null,
// //                   ),
// //                 ),
// //               ),

// //               const SizedBox(height: 20),
// //               ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.green[700],
// //                   padding: const EdgeInsets.symmetric(vertical: 14),
// //                   textStyle: const TextStyle(fontSize: 16),
// //                 ),
// //                 onPressed: () {
// //                   if (_formKey.currentState!.validate()) {
// //                     submitToSheet();
// //                   }
// //                 },
// //                 child: const Text("Submit Question", style: TextStyle(color: Colors.white)),
// //               )
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:flutter_math_fork/flutter_math.dart';
// import 'package:http/http.dart' as http;

// class InputPage extends StatefulWidget {
//   @override
//   _InputPageState createState() => _InputPageState();
// }

// class _InputPageState extends State<InputPage> {
//   final _formKey = GlobalKey<FormState>();
//   final Map<String, TextEditingController> controllers = {
//     'Question': TextEditingController(),
//     'Image URL (optional)': TextEditingController(),
//     'i (optional)': TextEditingController(),
//     'ii (optional)': TextEditingController(),
//     'iii (optional)': TextEditingController(),
//     'iv (optional)': TextEditingController(),
//     'Option A': TextEditingController(),
//     'Option B': TextEditingController(),
//     'Option C': TextEditingController(),
//     'Option D': TextEditingController(),
//   };

//   int? correctAnswerIndex;
//   String selectedSubject = 'Math';
//   final List<String> subjects = ['Math', 'Zoology', 'Botany'];

//   Future<void> submitToSheet() async {
//     const url = 'https://script.google.com/macros/s/AKfycbyleIVwnLZA_Tv0uNdmmmYpOe5lsA2N_CVnSVttfJ6IKEt8p1pQP4XlEh_B0WLqd0IitA/exec';

//     final Map<String, String> data = {
//       'question': controllers['Question']?.text ?? '',
//       'image': controllers['Image URL (optional)']?.text ?? '',
//       'i': controllers['i (optional)']?.text ?? '',
//       'ii': controllers['ii (optional)']?.text ?? '',
//       'iii': controllers['iii (optional)']?.text ?? '',
//       'iv': controllers['iv (optional)']?.text ?? '',
//       'optionA': controllers['Option A']?.text ?? '',
//       'optionB': controllers['Option B']?.text ?? '',
//       'optionC': controllers['Option C']?.text ?? '',
//       'optionD': controllers['Option D']?.text ?? '',
//       'correctAnswer': correctAnswerIndex?.toString() ?? '',
//       'subject': selectedSubject,
//     };

//     try {
//       final response = await http.post(
//               Uri.parse(url),
//               headers: {"Content-Type": "application/json"},
//               // body: jsonEncode(data),
//               body: jsonEncode({
//     "question": "Test",
//     "CorrectAnswerIndex": "1",
//     "Subject": "Math"
//   }),
//             );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Submitted successfully!")),
//         );
//         controllers.values.forEach((controller) => controller.clear());
//         setState(() => correctAnswerIndex = null);
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Error: ${response.statusCode}")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Exception: $e")),
//       );
//     }
//   }

//   Widget buildTextField(String label, {bool required = true}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: TextFormField(
//         controller: controllers[label]!,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//         validator: (value) {
//           if (!required || label.contains('(optional)')) return null;
//           return value == null || value.isEmpty ? 'Enter $label' : null;
//         },
//       ),
//     );
//   }

//   Widget buildLatexPreview(String tex) {
//     try {
//       return Math.tex(
//         tex,
//         mathStyle: MathStyle.text,
//         textStyle: const TextStyle(fontSize: 16),
//       );
//     } catch (e) {
//       return Text(tex);
//     }
//   }

//   Widget buildImagePreview(String path) {
//     if (path.isEmpty) return SizedBox.shrink();

//     if (path.startsWith('http')) {
//       return Padding(
//         padding: const EdgeInsets.only(top: 10),
//         child: Image.network(
//           path,
//           height: 150,
//           errorBuilder: (_, __, ___) => Text("Image not found (network)"),
//         ),
//       );
//     } else {
//       return Padding(
//         padding: const EdgeInsets.only(top: 10),
//         child: Image.asset(
//           path,
//           height: 150,
//           errorBuilder: (_, __, ___) => Text("Image not found (asset)"),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final optionLabels = ['Option A', 'Option B', 'Option C', 'Option D'];

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Add Quiz Question', style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.purple[700],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Card(
//                 elevation: 3,
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: DropdownButtonFormField<String>(
//                     decoration: InputDecoration(
//                       labelText: "Subject",
//                       border: OutlineInputBorder(),
//                     ),
//                     value: selectedSubject,
//                     items: subjects.map((subj) => DropdownMenuItem(
//                       value: subj,
//                       child: Text(subj),
//                     )).toList(),
//                     onChanged: (value) {
//                       setState(() {
//                         selectedSubject = value!;
//                       });
//                     },
//                   ),
//                 ),
//               ),

//               Card(
//                 elevation: 3,
//                 margin: const EdgeInsets.symmetric(vertical: 10),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       buildTextField('Question'),
//                       const SizedBox(height: 6),
//                       buildTextField('Image URL (optional)', required: false),
//                       const SizedBox(height: 12),
//                       Text("Preview:"),
//                       const SizedBox(height: 6),
//                       buildLatexPreview(controllers['Question']!.text),
//                       buildImagePreview(controllers['Image URL (optional)']!.text),
//                       const SizedBox(height: 10),
//                       buildTextField('i (optional)', required: false),
//                       buildTextField('ii (optional)', required: false),
//                       buildTextField('iii (optional)', required: false),
//                       buildTextField('iv (optional)', required: false),
//                     ],
//                   ),
//                 ),
//               ),

//               Card(
//                 elevation: 3,
//                 margin: const EdgeInsets.only(bottom: 10),
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: Column(
//                     children: optionLabels.map((label) => buildTextField(label)).toList(),
//                   ),
//                 ),
//               ),

//               Card(
//                 elevation: 3,
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: DropdownButtonFormField<int>(
//                     decoration: InputDecoration(
//                       labelText: "Correct Answer",
//                       border: OutlineInputBorder(),
//                     ),
//                     value: correctAnswerIndex,
//                     items: List.generate(4, (index) {
//                       return DropdownMenuItem(
//                         value: index,
//                         child: Text(optionLabels[index]),
//                       );
//                     }),
//                     onChanged: (value) {
//                       setState(() {
//                         correctAnswerIndex = value;
//                       });
//                     },
//                     validator: (value) =>
//                       value == null ? 'Select correct answer' : null,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green[700],
//                   padding: const EdgeInsets.symmetric(vertical: 14),
//                   textStyle: const TextStyle(fontSize: 16),
//                 ),
//                 onPressed: () {
//                   if (_formKey.currentState!.validate()) {
//                     submitToSheet();
//                   }
//                 },
//                 child: const Text("Submit Question", style: TextStyle(color: Colors.white)),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> controllers = {
    'Question': TextEditingController(),
    'i (optional)': TextEditingController(),
    'ii (optional)': TextEditingController(),
    'iii (optional)': TextEditingController(),
    'iv (optional)': TextEditingController(),
    'Option A': TextEditingController(),
    'Option B': TextEditingController(),
    'Option C': TextEditingController(),
    'Option D': TextEditingController(),
  };

  int? correctAnswerIndex;
  String selectedSubject = 'Math';
  final List<String> subjects = ['Math', 'Zoology', 'Botany'];

  Future<void> submitToSheet() async {
    const url =
        'https://script.google.com/macros/s/AKfycbwvE9Rc0YWTDxY-urn8y8vLZduwgJme2sKIwY5RRhAJfzs29Y3uUeULfb-MkOVkv74IlQ/exec';

    final Map<String, String> data = {
      for (var entry in controllers.entries) entry.key: entry.value.text,
      'CorrectAnswerIndex': correctAnswerIndex.toString(),
      'Subject': selectedSubject,
    };

    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Submitted successfully!")),
      );
      controllers.values.forEach((controller) => controller.clear());
      setState(() => correctAnswerIndex = null);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${response.statusCode}")),
      );
    }
  }

  Widget buildTextField(String label, {bool required = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextFormField(
        controller: controllers[label]!,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (!required || label.contains('(optional)')) return null;
          return value == null || value.isEmpty ? 'Enter $label' : null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final optionLabels = ['Option A', 'Option B', 'Option C', 'Option D'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Add Quiz Question'),
        backgroundColor: Colors.purple[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Subject Dropdown
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "Subject",
                      border: OutlineInputBorder(),
                    ),
                    value: selectedSubject,
                    items: subjects
                        .map((subj) => DropdownMenuItem(
                              value: subj,
                              child: Text(subj),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedSubject = value!;
                      });
                    },
                  ),
                ),
              ),

              // Question + Subpoints
              Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      buildTextField('Question'),
                      buildTextField('i (optional)', required: false),
                      buildTextField('ii (optional)', required: false),
                      buildTextField('iii (optional)', required: false),
                      buildTextField('iv (optional)', required: false),
                    ],
                  ),
                ),
              ),

              // Options
              Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: optionLabels
                        .map((label) => buildTextField(label))
                        .toList(),
                  ),
                ),
              ),

              // Correct Answer Dropdown
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: DropdownButtonFormField<int>(
                    decoration: InputDecoration(
                      labelText: "Correct Answer",
                      border: OutlineInputBorder(),
                    ),
                    value: correctAnswerIndex,
                    items: List.generate(4, (index) {
                      return DropdownMenuItem(
                        value: index,
                        child: Text(optionLabels[index]),
                      );
                    }),
                    onChanged: (value) {
                      setState(() {
                        correctAnswerIndex = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Select correct answer' : null,
                  ),
                ),
              ),

              // Submit Button
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  padding: EdgeInsets.symmetric(vertical: 14),
                  textStyle: TextStyle(fontSize: 16),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    submitToSheet();
                  }
                },
                child: Text("Submit Question"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
