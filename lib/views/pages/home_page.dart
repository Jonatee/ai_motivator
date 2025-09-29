import 'package:ai_motivator/data/constants.dart';
import 'package:ai_motivator/data/notifiers.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:ai_motivator/views/widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ai_motivator/views/pages/response_card_page.dart';
import 'package:lottie/lottie.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController controllerPrompt = TextEditingController();

  Future<String> getData(String prompt) async {
    var url = Uri.https(
      'generate-quote.oluwolejonatee.workers.dev',
      '/generate-quote',
    );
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
      return Future.error(response);
    }
  }

  Future<void> saveQuote(String text) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/quotes.json');

    List<String> quotes = [];
    if (await file.exists()) {
      final content = await file.readAsString();
      quotes = List<String>.from(jsonDecode(content));
    }

    quotes.add(text);
    await file.writeAsString(jsonEncode(quotes));
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: MyAppBar(title:'AI'),
       body: Padding(
         padding: EdgeInsets.all(10.0),
         child: Center(
           child: SingleChildScrollView(
             child: Column(
               children: [
                 Lottie.asset("assets/lotties/MentalHealth.json", height: 300),
                 SizedBox(height: 30),
                 FittedBox(
                   child: Text(
                     'Feeling Down?!',
                     style: GoogleFonts.comicNeue(
                       fontSize: 80.0,
                       fontWeight: FontWeight.bold,
                       color: KColour.generalDarkThemeColour,
                     ),

                   ),
                 ),
                 SizedBox(height: 5.0),
                 FittedBox(
                   child: Text(
                     'We are here to help you '
                         'And put a smile on your face!',
                     maxLines: 3,
                     softWrap: true,
                     style: GoogleFonts.spaceGrotesk(fontSize:35.0, color: Colors.grey),
                   ),
                 ),
                 SizedBox(height: 5.0),
                 Padding(padding: EdgeInsetsGeometry.all(20.0),
                   child: TextField(
                     autocorrect: true,
                     controller: controllerPrompt,
                     minLines: 6,
                     style: isDarkModeNotifier.value ? KGoogleFont.notoSanTextFont :  GoogleFonts.nunitoSans(
                         color: Colors.black,
                         fontWeight: FontWeight.bold,
                         fontSize: 25.0,
                         letterSpacing: 1.1,
                     ),
                     maxLines: 15,
                     decoration: InputDecoration(
                       hintText: "Tell me how you're feeling",
                       hintFadeDuration:Duration(seconds: 5),
                       hintStyle: TextStyle(fontWeight: FontWeight.w100,fontSize: 18.0),

                       border: OutlineInputBorder(
                         borderRadius: BorderRadius.circular(30.0),

                       ),
                      contentPadding: EdgeInsets.all(15.0),
                     ),
                   ),
                 ),
                 SizedBox(height: 20.0),

                 ElevatedButton(
                   onPressed: () async {
                     if(controllerPrompt.text == '')
                       {
                         ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                             content:Center(
                               child:Text('Please Input Your Mood',
                                 style: KGoogleFont.nunitoTextFont,)
                             ),
                             backgroundColor: Colors.red,
                             duration: Duration(seconds: 5),
                             behavior: SnackBarBehavior.floating,
                             margin: EdgeInsets.fromLTRB(0, 0, 0,60),
                           ),
                         );
                       }
                     else{
                       final response = await getData(controllerPrompt.text);
                       await saveQuote(response);
                       Navigator.push(
                         context,
                         MaterialPageRoute(
                           builder: (context) => ResponseCardPage(response: response),
                         ),
                       );
                     }
                     },
                   style: ElevatedButton.styleFrom(
                     alignment: Alignment.center,
                     minimumSize: Size(350.0, 70.0),
                     backgroundColor: KColour.generalDarkThemeColour,

                   ),
                   child: Text(
                     'Generate!',
                     style: GoogleFonts.notoSansTagbanwa(
                       color: KColour.buttonTextColorForDarkTheme,
                       fontWeight: FontWeight.bold,
                       fontSize: 25.0,
                       letterSpacing: 1.2,
                     ),
                   ),
                 ),

               ],
             ),
           ),
         )
       ),
    );
  }
}
