import 'package:adventurer_guild/pages/quest_page.dart';
import 'package:adventurer_guild/pages/login_page.dart';
import 'package:adventurer_guild/widgets/detail_quest_widget.dart';
import 'package:adventurer_guild/pages/register_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        useMaterial3: true,
        // Menghilangkan bayangan garis bawah AppBar agar lebih bersih
        appBarTheme: const AppBarTheme(scrolledUnderElevation: 0),
      ),
        initialRoute: "/",
          onGenerateRoute: (settings) {
            // Ubah "/" menjadi LoginPage
            if (settings.name == "/") {
              return MaterialPageRoute(builder: (context) => const LoginPage());
            }
            
            // Tambahkan route khusus untuk Register jika diperlukan
            if (settings.name == "/register") {
              return MaterialPageRoute(builder: (context) => const RegisterPage());
            }

            // Route ke Home (Quest List) tetap sama
            if (settings.name == "/home") {
              final args = settings.arguments as Map<String, dynamic>;
              return MaterialPageRoute(builder: (context) => MyApp(userData: args));
            }

        // Route Halaman Detail Quest
        if (settings.name == "/detail") {
          return MaterialPageRoute(
            builder: (context) => const DetailQuestWidget(),
            settings: settings, // SANGAT PENTING: Mencegah error merah (Null Check)
          );
        }
        return null;
      },
    ),
  );
}

class MyApp extends StatelessWidget {
  final Map<String, dynamic> userData;
  const MyApp({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Adventure Guild", 
          style: TextStyle(fontWeight: FontWeight.bold)
        ),
        centerTitle: true, // Membuat judul di tengah agar rapi
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      // Mengirimkan data dari Register ke QuestPage
      body: QuestPage(
        name: userData['name'] ?? "Adventurer",
        level: userData['level'] ?? 1,
        rank: userData['rank'] ?? "F",
        role: userData['role'] ?? "Novice",
      ),
    );
  }
}