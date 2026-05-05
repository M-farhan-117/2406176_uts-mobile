import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailQuestWidget extends StatelessWidget {
  const DetailQuestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil data arguments dan gunakan tanda tanya (?) serta 'as Map?' 
    // agar aplikasi tidak crash jika data kosong (Null Safety)
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final colorScheme = Theme.of(context).colorScheme;

    // Proteksi: Jika args null, tampilkan layar loading/eror (Mencegah Layar Merah)
    if (args == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Error")),
        body: const Center(child: Text("Data quest tidak ditemukan")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Quest Detail", style: GoogleFonts.bubblegumSans()),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Quest (Instruksi #7: Menampilkan seluruh data)
            Image.network(
              args['image'], 
              height: 250, 
              width: double.infinity, 
              fit: BoxFit.cover,
              // Menghindari error jika gambar gagal load
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 50),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul Quest
                  Text(
                    args['title'], 
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)
                  ),
                  const SizedBox(height: 12),

                  // Info Rank & Reward
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Rank", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          Text(args['rank'], style: TextStyle(fontSize: 20, color: colorScheme.primary, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text("Reward", style: TextStyle(color: Colors.grey, fontSize: 12)),
                          Text(args['reward'], style: const TextStyle(fontSize: 20, color: Colors.orange, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  
                  const Divider(height: 40),

                  // Deskripsi
                  const Text("Description:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    args['desc'], 
                    style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87)
                  ),
                  
                  const SizedBox(height: 50),

                  // Button Ambil Quest (Instruksi #7 & #8)
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: args['complete'] == true 
                        ? null // Tombol nonaktif jika sudah selesai
                        : () {
                            // Mengirim 'true' ke halaman sebelumnya (Instruksi #8)
                            Navigator.pop(context, true); 
                          },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        backgroundColor: colorScheme.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(
                        args['complete'] == true ? "Selesai" : "Ambil Quest",
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}