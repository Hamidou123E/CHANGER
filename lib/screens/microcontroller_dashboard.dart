import 'package:flutter/material.dart';
import 'package:projet_evenements/constants.dart';

class MicrocontrollerDashboard extends StatefulWidget {
  const MicrocontrollerDashboard({super.key});

  @override
  _MicrocontrollerDashboardState createState() => _MicrocontrollerDashboardState();
}

class _MicrocontrollerDashboardState extends State<MicrocontrollerDashboard> {
  bool isLedOn = false;
  bool isFanOn = false;
  bool isRelayOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Surveillance Microcontrôleur"),
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusHeader(),
            const SizedBox(height: 20),
            const Text(
              "Capteurs",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _buildSensorCard("Température", "24.5°C", Icons.thermostat, Colors.orange),
                _buildSensorCard("Humidité", "60%", Icons.water_drop, Colors.blue),
                _buildSensorCard("Luminosité", "450 Lux", Icons.light_mode, Colors.yellow[700]!),
                _buildSensorCard("Pression", "1013 hPa", Icons.compress, Colors.green),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Actionneurs / Périphériques",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildControlTile("LED Témoin", isLedOn, (val) => setState(() => isLedOn = val), Icons.lightbulb),
            _buildControlTile("Ventilateur", isFanOn, (val) => setState(() => isFanOn = val), Icons.air),
            _buildControlTile("Relais Pompe", isRelayOn, (val) => setState(() => isRelayOn = val), Icons.power),
            const SizedBox(height: 20),
            const Text(
              "Visualisation des données",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildMockChart(),
            const SizedBox(height: 20),
            const Text(
              "Logs Système",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _buildLogs(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kPrimaryLightColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("ESP32 - Station 01", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text("ID: 8C:AA:B5:12:34:56", style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 5),
                  const Text("En ligne", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
              const Text("Uptime: 12h 45m", style: TextStyle(fontSize: 11)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSensorCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), spreadRadius: 2, blurRadius: 5),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildControlTile(String title, bool value, Function(bool) onChanged, IconData icon) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15), side: BorderSide(color: Colors.grey.withOpacity(0.2))),
      child: ListTile(
        leading: Icon(icon, color: kPrimaryColor),
        title: Text(title),
        trailing: Switch(
          value: value,
          activeColor: kPrimaryColor,
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildMockChart() {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
      ),
      child: CustomPaint(
        painter: ChartPainter(),
        child: const Center(child: Text("Graphique Temps Réel", style: TextStyle(color: Colors.grey))),
      ),
    );
  }

  Widget _buildLogs() {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("[14:20:01] Système démarré", style: TextStyle(color: Colors.green, fontSize: 10, fontFamily: 'monospace')),
            Text("[14:20:05] Connexion WiFi établie (IP: 192.168.1.50)", style: TextStyle(color: Colors.white, fontSize: 10, fontFamily: 'monospace')),
            Text("[14:21:10] Capteur DHT11: lecture OK", style: TextStyle(color: Colors.white, fontSize: 10, fontFamily: 'monospace')),
            Text("[14:22:15] Commande LED_ON reçue", style: TextStyle(color: Colors.blue, fontSize: 10, fontFamily: 'monospace')),
            Text("[14:25:30] Alerte: Seuil température dépassé (28°C)", style: TextStyle(color: Colors.red, fontSize: 10, fontFamily: 'monospace')),
          ],
        ),
      ),
    );
  }
}

class ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kPrimaryColor.withOpacity(0.5)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.lineTo(size.width * 0.2, size.height * 0.6);
    path.lineTo(size.width * 0.4, size.height * 0.8);
    path.lineTo(size.width * 0.6, size.height * 0.4);
    path.lineTo(size.width * 0.8, size.height * 0.5);
    path.lineTo(size.width, size.height * 0.3);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
