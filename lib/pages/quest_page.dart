import 'package:adventurer_guild/widgets/header_widget.dart';
import 'package:adventurer_guild/widgets/quest_widget.dart';
import 'package:adventurer_guild/widgets/chip_widget.dart'; 
import 'package:flutter/material.dart';

class QuestPage extends StatefulWidget {
  final String name;
  final int level;
  final String role;
  final String rank;

  const QuestPage({
    super.key,
    required this.name,
    required this.level,
    required this.rank,
    required this.role,
  });

  @override
  State<QuestPage> createState() => _QuestPageState();
}

class _QuestPageState extends State<QuestPage> {
  // Instruksi #4: Data Quest Lengkap (Title, Rank, Reward, Image, Desc)
  final Map<String, Map<String, dynamic>> _myQuests = {
    '1': {
      'complete': false,
      'rank': "D",
      'title': "Hunt 10 Wolf",
      'reward': "500 Gold",
      'image': "https://images.unsplash.com/photo-1557008075-7f2c5efa4cfd?q=80&w=1000",
      'desc': "Wolves are terrorizing the northern outskirts. The villagers are scared, please thin out their numbers."
    },
    '2': {
      'complete': false,
      'rank': "S",
      'title': "Defeat Fire Dragon",
      'reward': "50.000 Gold",
      'image': "https://images.unsplash.com/photo-1615678815958-5910c6811c25?q=80&w=1000",
      'desc': "An ancient Fire Dragon has awakened in the Volcanic Peaks. Only a master adventurer can face this beast."
    },
    '3': {
      'complete': false,
      'rank': "B",
      'title': "Protect the Caravan",
      'reward': "2.500 Gold",
      'image': "https://images.unsplash.com/photo-1534067783941-51c9c23ecefd?q=80&w=1000",
      'desc': "A merchant caravan needs protection from mountain bandits on their way to the capital."
    },
  };

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Bagian Header & Status Bar (HP, EXP, GOLD)
        Container(
          padding: const EdgeInsets.all(12),
          width: double.infinity,
          decoration: BoxDecoration(color: colorScheme.surface),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Instruksi #3: Menggunakan data dari Register Page
              HeaderWidget(
                name: widget.name,
                level: widget.level,
                role: widget.role,
                rank: widget.rank,
              ),
              const SizedBox(height: 16),
              
              // Barisan Icon HP, EXP, GOLD (Sesuai Gambar Referensi)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  const ChipWidget(
                    color: Colors.red,
                    icon: Icons.favorite,
                    label: "HP: ",
                    value: 100,
                  ),
                  const ChipWidget(
                    color: Colors.blue,
                    icon: Icons.auto_awesome,
                    label: "EXP: ",
                    value: 450,
                  ),
                  ChipWidget(
                    color: Colors.orange[700]!,
                    icon: Icons.monetization_on,
                    label: "Gold: ",
                    value: 1250,
                  ),
                ],
              ),

              const SizedBox(height: 20),
              const Text(
                "Today's Quest",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        // Daftar Quest - Instruksi #5
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _myQuests.length,
            itemBuilder: (context, index) {
              String key = _myQuests.keys.elementAt(index);
              Map<String, dynamic> quest = _myQuests[key]!;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: QuestWidget(
                  complete: quest['complete'] as bool,
                  rank: quest['rank'] as String,
                  title: quest['title'] as String,
                  reward: quest['reward'] as String,
                  image: quest['image'] as String,
                  desc: quest['desc'] as String,
                  onTap: () async {
                    // Instruksi #6: Navigasi ke detail
                    final result = await Navigator.pushNamed(
                      context,
                      "/detail",
                      arguments: quest, // Data dikirim secara utuh (Mencegah error merah)
                    );

                    // Instruksi #8: Merubah status jika tombol "Ambil Quest" diklik
                    if (result == true) {
                      setState(() {
                        _myQuests[key]!['complete'] = true;
                      });
                    }
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}