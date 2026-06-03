import 'package:flutter/material.dart';
import 'conseils.dart';

class Calcul extends StatefulWidget {
  const Calcul({super.key});

  @override
  State<Calcul> createState() => _CalculState();
}

class _CalculState extends State<Calcul> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController distance = TextEditingController();
  String selectedVehicule = "Voiture essence";
  String resultat = "";

  double calculerCO2(double distance, String vehicule) {
    double facteur;
    if (vehicule == "Voiture essence") {
      facteur = 0.192;
    } else if (vehicule == "Voiture diesel") {
      facteur = 0.171;
    } else if (vehicule == "Bus") {
      facteur = 0.105;
    } else if (vehicule == "Vélo / marche") {
      facteur = 0;
    } else {
      facteur = 0.05;
    }
    return distance * facteur;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calcul de l'empreinte carbone"),
        backgroundColor: Colors.green,
      ),
      body: Form(
        key: formKey,
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                "Bienvenue dans EcoTrack ",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: distance,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Distance parcourue (km)",
                  hintText: "Entrer la distance",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer une distance';
                  }
                  double? d = double.tryParse(value);
                  if (d == null) {
                    return 'Veuillez entrer un nombre valide';
                  }
                  if (d < 0) {
                    return 'La distance ne peut pas être négative';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: selectedVehicule,
                items: [
                  "Voiture essence",
                  "Voiture diesel",
                  "Bus",
                  "Vélo / marche",
                  "Électrique",
                ].map((v) => DropdownMenuItem(
                      value: v,
                      child: Text(v),
                    )).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedVehicule = value!;
                  });
                },
                decoration: InputDecoration(
                  labelText: "Catégorie du véhicule",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    double d = double.parse(distance.text);
                    double co2 = calculerCO2(d, selectedVehicule);
                    setState(() {
                      resultat =
                          "Empreinte carbone : ${co2.toStringAsFixed(3)} kg CO₂";
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Conseils(),
                      ),
                    );
                  }
                },
                child: const Text("Calculer"),
              ),
              const SizedBox(height: 20),
              Text(
                resultat,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}