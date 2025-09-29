import 'package:flutter/material.dart';
import 'package:ai_motivator/views/pages/home_page.dart';
import 'package:ai_motivator/views/widgets/navbar_actionmode_widget.dart';

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Map'),
        centerTitle: true,
        actions: [
          NavbarActionModeWidget(),
        ],
      ),
      body: HomePage(),

    );
  }
}
