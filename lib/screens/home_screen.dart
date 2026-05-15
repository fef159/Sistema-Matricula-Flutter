import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'perfil_screen.dart';
import 'registrar_alumno_screen.dart';
import 'listar_alumnos_screen.dart';
import 'faq_screen.dart';

class _MenuData {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  _MenuData(this.icon, this.label, this.subtitle, this.color);
}

class HomeScreen extends StatelessWidget {
  final List<_MenuData> items = [
    _MenuData(Icons.person_rounded, 'Perfil',
        'Ver información del administrador', Color(0xFF5C6BC0)),
    _MenuData(Icons.person_add_rounded, 'Registrar Alumno',
        'Agregar un nuevo alumno al sistema', Color(0xFF26A69A)),
    _MenuData(Icons.people_rounded, 'Listar Alumnos',
        'Ver y gestionar todos los alumnos', Color(0xFF42A5F5)),
    _MenuData(Icons.help_rounded, 'Preguntas Frecuentes',
        'Consultas y ayuda del sistema', Color(0xFFEF6C00)),
    _MenuData(Icons.logout_rounded, 'Cerrar Sesión',
        'Salir de la cuenta actual', Color(0xFFE53935)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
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
            padding: EdgeInsets.fromLTRB(24, 52, 24, 28),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, color: Colors.white, size: 30),
                ),
                SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Juan Pérez',
                        style: TextStyle(color: Colors.white, fontSize: 17,
                            fontWeight: FontWeight.bold)),
                    Text('Administrador',
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isLogout = index == items.length - 1;
                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        switch (index) {
                          case 0:
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) => PerfilScreen()));
                            break;
                          case 1:
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) => RegistrarAlumnoScreen()));
                            break;
                          case 2:
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) => ListarAlumnosScreen()));
                            break;
                          case 3:
                            Navigator.push(context,
                                MaterialPageRoute(builder: (_) => FaqScreen()));
                            break;
                          case 4:
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (_) => LoginScreen()));
                            break;
                        }
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: item.color.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(item.icon, color: item.color, size: 24),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.label,
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                          color: isLogout ? Color(0xFFE53935) : Color(0xFF1A237E))),
                                  SizedBox(height: 2),
                                  Text(item.subtitle,
                                      style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                                ],
                              ),
                            ),
                            Icon(Icons.chevron_right_rounded, color: Colors.grey[300]),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}