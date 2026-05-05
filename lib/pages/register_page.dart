import 'package:adventurer_guild/widgets/input_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _levelController = TextEditingController();
  final _rankController = TextEditingController();
  final _jobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 60),
              Text("Register", style: GoogleFonts.bubblegumSans(fontSize: 40)),
              const SizedBox(height: 30),
              Inputfieldwidget(
                controller: _nameController,
                label: "Name",
                hintText: "Your Name",
                validator: (v) => v!.isEmpty ? "Nama tidak boleh kosong" : null,
              ),
              const SizedBox(height: 16),
              Inputfieldwidget(
                controller: _passwordController,
                label: "Password",
                hintText: "Min 8 characters",
                validator: (v) => v!.length < 8 ? "Password minimal 8 karakter" : null,
              ),
              const SizedBox(height: 16),
              Inputfieldwidget(
                controller: _levelController,
                label: "Level",
                hintText: "Numbers only",
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (v) => v!.isEmpty ? "Isi level" : null,
              ),
              const SizedBox(height: 16),
              Inputfieldwidget(
                controller: _rankController,
                label: "Rank",
                hintText: "Letters only (A, B, S)",
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp('[a-zA-Z]'))],
                validator: (v) => v!.isEmpty ? "Isi rank" : null,
              ),
              const SizedBox(height: 16),
              Inputfieldwidget(
                controller: _jobController,
                label: "Job Class",
                hintText: "Warrior, Mage, etc",
                validator: (v) => v!.isEmpty ? "Isi Job" : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacementNamed(context, "/home", arguments: {
                        'name': _nameController.text,
                        'level': int.parse(_levelController.text),
                        'role': _jobController.text,
                        'rank': _rankController.text.toUpperCase(),
                      });
                    }
                  },
                  child: const Text("Register"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}