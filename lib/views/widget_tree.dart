import 'package:ai_motivator/views/widgets/appbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:ai_motivator/views/pages/home_page.dart';

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "Motiva-AI"),
      body: HomePage(),

    );
  }
}
