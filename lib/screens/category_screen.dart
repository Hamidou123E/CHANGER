import 'package:flutter/material.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  CategoryScreenState createState() => CategoryScreenState();
}

class CategoryScreenState extends State<CategoryScreen> {
  // Liste des catégories
  final List<String> categories = [
    'Tous',
    'Professionnel',
    'Personnel',
    'Autres',
  ];

  String? selectedCategory = 'Tous'; // Catégorie sélectionnée par défaut

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catégories'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Dropdown pour sélectionner une catégorie
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: DropdownButton<String>(
              value: selectedCategory,
              onChanged: (String? newValue) {
                setState(() {
                  selectedCategory = newValue;
                });

                // Logique pour filtrer les événements selon la catégorie sélectionnée
                if (newValue != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EventsByCategoryScreen(
                        category: newValue,
                      ),
                    ),
                  );
                }
              },
              items: categories.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    style: const TextStyle(fontSize: 18),
                  ),
                );
              }).toList(),
            ),
          ),
          // Autres éléments ou widgets peuvent être ajoutés ici
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Logique pour ajouter une nouvelle catégorie (optionnel)
          showAddCategoryDialog(context);
        },
        tooltip: 'Ajouter une catégorie',
        child: const Icon(Icons.add),
      ),
    );
  }

  // Fonction pour afficher une boîte de dialogue d'ajout de catégorie
  void showAddCategoryDialog(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Ajouter une catégorie'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: 'Nom de la catégorie'),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  setState(() {
                    categories.add(controller.text);
                  });
                }
                Navigator.of(context).pop();
              },
              child: const Text('Ajouter'),
            ),
          ],
        );
      },
    );
  }
}

// Écran pour afficher les événements par catégorie
class EventsByCategoryScreen extends StatelessWidget {
  final String category;

  const EventsByCategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Événements: $category'),
      ),
      body: Center(
        child: Text(
          'Affichage des événements pour la catégorie : $category',
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
