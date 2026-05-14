import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Pour formater la date

class EventFormScreen extends StatefulWidget {
  const EventFormScreen({super.key});

  @override
  EventFormScreenState createState() => EventFormScreenState();
}

class EventFormScreenState extends State<EventFormScreen> {
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;

  // Liste des catégories
  final List<String> _categories = [
    'Tous',
    'Professionnel',
    'Personnel',
    'Autres'
  ];

  // Variable pour stocker la catégorie sélectionnée
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créer un Événement'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 111, 53, 165),
        elevation: 10,
      ),
      body: Container(
        color: const Color(0xFFF7F7F7),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 40.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Champ de titre
                TextFormField(
                  decoration: _inputDecoration('Titre'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Le titre est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Champ de localisation
                TextFormField(
                  decoration: _inputDecoration('Localisation'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'La localisation est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Champ de description
                TextFormField(
                  decoration: _inputDecoration('Description'),
                  maxLines: 4,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'La description est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Sélection de la catégorie (Dropdown)
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory,
                  decoration: _inputDecoration('Catégorie'),
                  items: _categories.map((category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'La catégorie est obligatoire';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Sélection de la date
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _selectedDate == null
                            ? 'Aucune date sélectionnée'
                            : 'Date : ${DateFormat('dd/MM/yyyy').format(_selectedDate!)}', // Formatage de la date
                        style: const TextStyle(
                            fontSize: 16, color: Colors.black54),
                        overflow:
                            TextOverflow.ellipsis, // Gestion du débordement
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _pickDate,
                      style: _elevatedButtonStyle(
                        backgroundColor:
                            const Color.fromARGB(255, 111, 53, 165),
                      ),
                      child: const Text(
                        'Choisir une date',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Boutons de sauvegarde et annulation
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Bouton Annuler
                    Flexible(
                      flex: 1, // Partage l'espace équitablement
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style:
                            _elevatedButtonStyle(backgroundColor: Colors.grey),
                        child: const Text(
                          'Annuler',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10), // Espacement entre les boutons
                    // Bouton Sauvegarder
                    Flexible(
                      flex: 1, // Partage l'espace équitablement
                      child: ElevatedButton(
                        onPressed: _saveForm,
                        style: _elevatedButtonStyle(
                          backgroundColor:
                              const Color.fromARGB(255, 111, 53, 165),
                        ),
                        child: const Text(
                          'Sauvegarder',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Méthode pour créer un style de décoration commun pour les TextFormField
  InputDecoration _inputDecoration(String labelText) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: const TextStyle(color: Colors.black87, fontSize: 16),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
            color: Color.fromARGB(255, 111, 53, 165), width: 2),
      ),
      contentPadding:
          const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
    );
  }

  // Méthode pour créer un style commun pour les ElevatedButton
  ButtonStyle _elevatedButtonStyle({required Color backgroundColor}) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: 20, vertical: 12), // Ajout de padding
    );
  }

  // Méthode pour sélectionner une date
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Méthode pour sauvegarder le formulaire
  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      // Sauvegardez les données ou effectuez une autre action
      Navigator.pop(context); // Retour à l'écran précédent
    }
  }
}
