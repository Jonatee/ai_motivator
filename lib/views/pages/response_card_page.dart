import 'package:ai_motivator/data/notifiers.dart';
import 'package:ai_motivator/views/widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class ResponseCardPage extends StatelessWidget {
  const ResponseCardPage({super.key, required this.response});
  final String response;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(
        title: 'Motivational Quote',
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(style: BorderStyle.solid,width:2.0,color: isDarkModeNotifier.value ? Colors.white60 : Colors.black54,strokeAlign:2.0),
            ),
            elevation: 6,
            shadowColor: Colors.black26,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(

                  ),
                  Card(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(style: BorderStyle.solid,width: 1.0,color: isDarkModeNotifier.value ? Colors.white60 : Colors.black54)
                    ),

                    child:Text(
                      "✨ Your Motivation ✨",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.teal[700],
                      )
                      ,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    response,
                    style: GoogleFonts.openSans(
                      fontSize: 18,
                      height: 1.4,
                      color: isDarkModeNotifier.value ? Colors.white : Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: response));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Quote copied to clipboard"),
                              duration: Duration(seconds: 3),
                              margin: EdgeInsets.fromLTRB(0, 0, 0, 30),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey[700],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 20,
                          ),
                        ),
                        icon: const Icon(Icons.copy),
                        label: const Text("Copy"),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 20,
                          ),
                        ),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text("Back"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
