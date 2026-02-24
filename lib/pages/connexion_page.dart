import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:initiation_flutter/widgets/safari_button.dart';

class ConnexionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: BoxConstraints.expand(),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF25E7A), Color(0xFF44388C)],
          ),
        ),
        padding: EdgeInsets.all(20),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 50),
              Text(
                "SAFARI",
                textAlign: TextAlign.center,
                style: GoogleFonts.monoton(color: Colors.white),
              ),
              SizedBox(height: 50),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "email",
                  prefixIcon: Icon(Icons.email, color: Color(0xFF44388C)),
                ),
              ),
              SizedBox(height: 30),
              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  hintText: "mot de pass",
                  prefixIcon: Icon(Icons.password, color: Color(0xFF44388C)),
                ),
              ),
              SizedBox(height: 30),
              SafariButton(libelle: "connectez-vous", onPressed: () {}),
              SizedBox(height: 30),
              Text(
                "pas encore connecte ?",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
              ),
              SizedBox(height: 30),
              SafariButton(
                libelle: "creer un compte",
                onPressed: () {
                  Navigator.of(context).pushNamed("/enregistrer");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
