import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Le contrôleur pour le calendrier
  late final ValueNotifier<DateTime> _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay =
        ValueNotifier(DateTime.now()); // Initialisation à la date actuelle
  }

  @override
  void dispose() {
    _selectedDay.dispose(); // Libérer les ressources lorsque la page est fermée
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calendrier'),
        backgroundColor: Color(0xFF6F35A5),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Afficher le calendrier
          TableCalendar(
            firstDay: DateTime.utc(2020, 01, 01),
            lastDay: DateTime.utc(2025, 12, 31),
            focusedDay: _selectedDay.value,
            selectedDayPredicate: (day) {
              // Vérifie si la journée est sélectionnée
              return isSameDay(_selectedDay.value, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              // Met à jour la journée sélectionnée
              setState(() {
                _selectedDay.value = selectedDay;
              });
            },
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
              leftChevronIcon: Icon(Icons.chevron_left, color: Colors.teal),
              rightChevronIcon: Icon(Icons.chevron_right, color: Colors.teal),
            ),
          ),
          // Afficher la date sélectionnée
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Jour sélectionné : ${_selectedDay.value.toLocal()}'
                  .split(' ')[0],
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
