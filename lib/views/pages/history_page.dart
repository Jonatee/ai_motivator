import 'dart:convert';
import 'dart:io';

import 'package:ai_motivator/data/constants.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';

// ===================== STORAGE =====================

Future<List<String>> loadQuotes() async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File('${dir.path}/quotes.json');
  if (await file.exists()) {
    final content = await file.readAsString();
    return List<String>.from(jsonDecode(content));
  }
  return [];
}

Future<void> clearQuotes() async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File('${dir.path}/quotes.json');
  if (await file.exists()) {
    await file.writeAsString(jsonEncode([])); // reset to empty list
  }
}
// ===================== UI =====================

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<String> _quotes = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final items = await loadQuotes();
    setState(() {
      _quotes = items;
    });
  }
  Future<void> _clear() async {
    await clearQuotes();
    setState(() {
      _quotes = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
      ),
      body: _quotes.isEmpty
          ? Center(child:
             SingleChildScrollView(child:
             Column(children: [
             Lottie.asset("assets/lotties/empty.json", height: 900),
             Text('Empty Quotes',style: KGoogleFont.nunitoTextFont,)
         ],),),)
          : ListView(
        padding: const EdgeInsets.all(12),
        children: List.generate(
          _quotes.length,
              (index) {
            final quote = _quotes[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Text(
                quote,
                style: const TextStyle(fontSize: 16),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_quotes.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Center(
                  child: Text(
                    'Quotes Already Deleted',
                    style: KGoogleFont.nunitoTextFont,
                  ),
                ),
                backgroundColor: Color.fromARGB(255, 255, 255, 204),
                duration: const Duration(seconds: 5),
                behavior: SnackBarBehavior.floating,
                margin: const EdgeInsets.fromLTRB(0, 0, 0, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
              ),
            );
          } else {
            _clear();
          }
        },
        tooltip: "Clear History",
        backgroundColor:
        _quotes.isEmpty ? Colors.grey : Theme.of(context).primaryColor,
        child: const Icon(Icons.delete_forever),
      ),
    );
  }
}
