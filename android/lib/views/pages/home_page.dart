import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ai_motivator/views/pages/response_card_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController controllerPrompt = TextEditingController();

  Future<String> getData(String prompt) async {
    var url = Uri.https('generate-quote.oluwolejonatee.workers.dev', '/generate-quote');
    // Perform POST request
    var response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(prompt), // Convert Map to JSON
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print('Success: ${response.body}');
      return response.body;
    } else {
      return CircularProgressIndicator().toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    String response;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              FittedBox(
                child: Text(
                  'Feeling Down?',
                  style: TextStyle(
                    fontSize: 32.0,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 20, 50, 100),
                  ),
                ),
              ),
              SizedBox(height: 5.0),
              FittedBox(
                child: Text(
                  'We are here to help you!',
                  style: TextStyle(fontSize: 24.0, color: Colors.grey),
                ),
              ),
              SizedBox(height: 10.0),
              TextField(
                autocorrect: true,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Prompt Me',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                   response = getData(controllerPrompt.text) as String;
                  getData(response);
                  Navigator.pop(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Scaffold(
                          appBar: AppBar(),
                          body: ResponseCardPage(response: response),
                        );
                      },
                    ),
                  );
                },
                child: ElevatedButton(
                  onPressed: () {
                  },
                  style: ElevatedButton.styleFrom(alignment: Alignment.center),
                  child: Text('Generate'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
