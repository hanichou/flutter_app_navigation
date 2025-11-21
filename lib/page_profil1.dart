import 'package:flutter/material.dart';

class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
      ),
      body: const Center(
        child: Text(
          "Bienvenue sur la page Profil !",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
