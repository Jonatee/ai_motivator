import 'package:ai_motivator/views/pages/history_page.dart';
import 'package:flutter/material.dart';
import 'package:ai_motivator/views/widgets/navbar_actionmode_widget.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MyAppBar({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      centerTitle: true,
      elevation: 4,
      actions: [
        NavbarActionModeWidget(),
        TextButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return HistoryPage();
                },
              ),
            );
          },
          icon: const Icon(Icons.history),
          label: const Text("Quote History"),
        ),
      ],
    );
  }

  // Needed for AppBar height
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
