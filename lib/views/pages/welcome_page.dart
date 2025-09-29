import 'package:ai_motivator/data/constants.dart';
import 'package:ai_motivator/data/notifiers.dart';
import 'package:ai_motivator/views/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset("assets/lotties/Hello.json", height: 400),
                SizedBox(height: 30),
                FittedBox(
                  child: Text(
                    'AI MOTIVATION',
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 7.0,
                      color: isDarkModeNotifier.value ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [FilledButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return HomePage();
                        },
                      ),
                    );
                  },

                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 50.0),
                    backgroundColor: KColour.generalDarkThemeColour,
                  ),
                  child: Text("Get Started",
                  style: KGoogleFont.nunitoTextFont),
                ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
