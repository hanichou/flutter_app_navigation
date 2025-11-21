import 'package:flutter/material.dart';
import 'page_profil.dart';
import 'page_infos.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Accueil"),
      ),

      // ====== DRAWER (menu latéral) ======
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                "Menu de navigation",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Accueil"),
              onTap: () {
                // On ferme simplement le menu si on est déjà sur Accueil
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profil"),
              onTap: () {
                Navigator.pop(context); // fermer le menu
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PageProfil(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("Infos"),
              onTap: () {
                Navigator.pop(context); // fermer le menu
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PageInfos(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      // ====== FIN DRAWER ======

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PageProfil()),
                );
              },
              child: const Text("Aller vers Profil"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PageInfos()),
                );
              },
              child: const Text("Aller vers Infos"),
            ),
          ],
        ),
      ),
    );
  }
}
