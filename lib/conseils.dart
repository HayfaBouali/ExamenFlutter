import 'package:flutter/material.dart';

class Conseils extends StatelessWidget {
  const Conseils({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conseils écologiques"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          Card(
            child: ListTile(
              title: const Text("Utilisez le vélo ou marchez"),
              subtitle: const Text(
                "Le vélo et la marche ne produisent aucune émission de CO₂.",
              ),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text("choisissez un véhicule électrique"),
              subtitle: const Text(
                "Les voitures électriques émettent beaucoup moins de CO₂.",
              ),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text("Pratiquez le covoiturage"),
              subtitle: const Text(
                "Partager votre voiture réduit les émissions par personne.",
              ),
            ),
          ),
        ],
      ),
    );
  }
}