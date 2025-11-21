import 'package:flutter/material.dart';

class PageInfos extends StatelessWidget {
  const PageInfos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Infos"),
      ),
      body: const Center(
        child: Text(
          "Bienvenue sur la page Infos !",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
