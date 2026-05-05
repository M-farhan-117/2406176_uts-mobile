import 'package:adventurer_guild/widgets/input_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil data
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    _levelController.dispose();
    _rankController.dispose();
    _jobController.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  final colorSheme = Theme.of(context).colorScheme;
  return Scaffold(
    backgroundColor: const Color(0xFFF8F9FA),
    // Tambahkan SingleChildScrollView di sini
    body: SingleChildScrollView( 
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: .center,
            children: [
              Text(
                "Guard's Identification Check",
                textAlign: TextAlign.center,
                style: GoogleFonts.bubblegumSans(
                  textStyle: TextStyle(
                    fontSize: 32,
                    fontWeight: .bold,
                    color: colorSheme.primary,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    const SizedBox(height: 16),
                    // Input Nama (Tidak boleh kosong)
                    Inputfieldwidget(
                      controller: _nameController,
                      label: "State Your Name",
                      hintText: "Identify yourself, traveler..",
                      validator: (value) => (value == null || value.isEmpty) 
                          ? "Nama tidak boleh kosong!" : null,
                    ),
                    const SizedBox(height: 16),

                    // Input Password (Instruksi: Minimal 8 Karakter)
                    Inputfieldwidget(
                      controller: _passwordController,
                      label: "Secret Cipher (Password)",
                      hintText: "At least 8 characters...",
                      // Pastikan Inputfieldwidget mendukung obscureText jika ingin disembunyikan
                      validator: (value) => (value == null || value.length < 8) 
                          ? "Password minimal terdiri dari 8 karakter!" : null,
                    ),
                    const SizedBox(height: 16),

                    // Input Level (Hanya Angka)
                    Inputfieldwidget(
                      controller: _levelController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      label: "Level of Attainment",
                      hintText: "Only numbers allowed...",
                      validator: (value) => (value == null || value.isEmpty) 
                          ? "Isi levelmu!" : null,
                    ),
                    const SizedBox(height: 16),

                    // Input Rank (Hanya Huruf)
                    Inputfieldwidget(
                      controller: _rankController,
                      maxLength: 1,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]')), // Hanya huruf
                      ],
                      label: "Guild Rank",
                      hintText: "A, B, C, etc...",
                      validator: (value) => (value == null || value.isEmpty) 
                          ? "Isi rank-mu!" : null,
                    ),
                    const SizedBox(height: 16),

                    // Input Job
                    Inputfieldwidget(
                      controller: _jobController,
                      label: "Job Class",
                      hintText: "Warrior, Mage, etc...",
                      validator: (value) => (value == null || value.isEmpty) 
                          ? "Pilih kelasmu!" : null,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // --- Submit Button ---
              SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacementNamed(
                        context,
                        "/home",
                        arguments: {
                          'name': _nameController.text,
                          'level': int.parse(_levelController.text),
                          'role': _jobController.text,
                          'rank': _rankController.text.toUpperCase(),
                        },
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorSheme.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    "Access the Guild",
                    style: GoogleFonts.bubblegumSans(
                      textStyle: TextStyle(
                        letterSpacing: 2,
                        fontSize: 22,
                        fontWeight: FontWeight.normal,
                        color: colorSheme.surface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
  ));
  }
}
