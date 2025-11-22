import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  void _submit() {
    setState(() {
      name2.text = name1.text;
    });
  }

  // ignore: non_constant_identifier_names
  void _Navgitor() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => nextpage(name: name1.text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("TextFild")),
        body: Column(
          children: [
            SizedBox(height: 20.0),
            TextField(
              decoration: InputDecoration(
                labelText: "Enter your name:",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              controller: name1,
            ),
            TextField(
              decoration: InputDecoration(
                labelText: "Tha name:",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              controller: name2,
              readOnly: true,
            ),
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                  ),
                  onPressed: () {
                    _submit();
                  },
                  child: Text('Submit'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[400],
                  ),
                  onPressed: () {
                    _Navgitor();
                  },
                  child: Text('Navgitor'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ignore: camel_case_types
class nextpage extends StatelessWidget {
  final String name;
  const nextpage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Navgitor')),
      body: Text('The Name is $name'),
    );
  }
}
