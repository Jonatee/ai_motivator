import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class KConstants {
  static const String themeModekey = 'themeModeKey';
}

class KValue {
  static const String basicLayout = "BasicLayout";
  static const String cleanUI = "Clean UI";
  static const String fixBugs = "Fix Bugs";
  static const String keyConcepts = "Key Concepts";
}

class KTextStyle {
  static const TextStyle titleTealText = TextStyle(
    fontSize: 20.0,
    color: Colors.teal,
    fontWeight: FontWeight.bold,
    fontFamily: 'Arial',
    letterSpacing: 1.2,
  );
  static const TextStyle titleBlackText = TextStyle(
    fontSize: 20.0,
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontFamily: 'Arial',
    letterSpacing: 1.2,
    fontStyle: FontStyle.italic,
  );
}
class KColour{
  static const Color generalDarkThemeColour = Color.fromARGB(255, 20, 50, 100);
  static const Color buttonTextColorForDarkTheme = Color.fromARGB(255, 32, 201, 151);
  static const Color buttonTextColor = Color.fromARGB(1, 40, 153, 239);
}
class KGoogleFont{
  static  TextStyle nunitoTextFont = GoogleFonts.nunito(
    color:KColour.buttonTextColorForDarkTheme,
    fontWeight: FontWeight.bold,
    fontSize: 25.0,
    letterSpacing: 1.1,
  );
  static  TextStyle  notoSanTextFont = GoogleFonts.nunitoSans(
    color: Colors.white,
    fontWeight: FontWeight.bold,
    fontSize: 25.0,
    letterSpacing: 1.1,
  );

}
