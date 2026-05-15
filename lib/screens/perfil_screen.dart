import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Perfil')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 36),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white24,
                    child: Text('JP',
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,
                            color: Colors.white)),
                  ),
                  SizedBox(height: 12),
                  Text('Juan Pérez',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  SizedBox(height: 4),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Administrador',
                        style: TextStyle(color: Colors.white, fontSize: 13)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  _InfoCard(icon: Icons.email_outlined, label: 'Correo electrónico',
                      value: 'juan.perez@escuela.com', color: Color(0xFF5C6BC0)),
                  SizedBox(height: 10),
                  _InfoCard(icon: Icons.phone_outlined, label: 'Teléfono',
                      value: '+51 999 888 777', color: Color(0xFF26A69A)),
                  SizedBox(height: 10),
                  _InfoCard(icon: Icons.location_on_outlined, label: 'Ubicación',
                      value: 'Lima, Perú', color: Color(0xFFEF6C00)),
                  SizedBox(height: 10),
                  _InfoCard(icon: Icons.calendar_today_outlined, label: 'Miembro desde',
                      value: 'Enero 2024', color: Color(0xFF42A5F5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoCard({required this.icon, required this.label,
      required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                SizedBox(height: 2),
                Text(value, style: TextStyle(fontSize: 15,
                    fontWeight: FontWeight.w600, color: Color(0xFF1A237E))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}