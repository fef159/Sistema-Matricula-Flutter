import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  final List<Map<String, dynamic>> faqs = const [
    {
      'pregunta': '¿Cómo registro un nuevo alumno?',
      'respuesta': 'Ve al menú principal y selecciona "Registrar Alumno". Completa los campos y presiona GUARDAR.',
      'icon': Icons.person_add_rounded,
      'color': Color(0xFF26A69A),
    },
    {
      'pregunta': '¿Puedo editar los datos de un alumno?',
      'respuesta': 'Sí. En "Listar Alumnos" presiona el ícono de lápiz en la tarjeta del alumno que deseas editar.',
      'icon': Icons.edit_rounded,
      'color': Color(0xFF42A5F5),
    },
    {
      'pregunta': '¿Cómo elimino un alumno?',
      'respuesta': 'En "Listar Alumnos" presiona el ícono de basura y confirma la eliminación en el diálogo.',
      'icon': Icons.delete_rounded,
      'color': Color(0xFFE53935),
    },
    {
      'pregunta': '¿Cómo cierro sesión?',
      'respuesta': 'Desde el menú principal selecciona "Cerrar Sesión" al final de la lista.',
      'icon': Icons.logout_rounded,
      'color': Color(0xFFEF6C00),
    },
    {
      'pregunta': '¿Los datos se guardan permanentemente?',
      'respuesta': 'Esta versión guarda los datos en memoria. Al cerrar la app los datos se pierden.',
      'icon': Icons.storage_rounded,
      'color': Color(0xFF5C6BC0),
    },
    {
      'pregunta': '¿Cuáles son las credenciales de acceso?',
      'respuesta': 'Usuario: admin@escuela.com  |  Contraseña: 1234',
      'icon': Icons.lock_rounded,
      'color': Color(0xFF1565C0),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Preguntas Frecuentes')),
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
            padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Row(
              children: [
                Icon(Icons.help_rounded, color: Colors.white, size: 28),
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Centro de ayuda',
                        style: TextStyle(color: Colors.white, fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    Text('${faqs.length} preguntas disponibles',
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: faqs.length,
              itemBuilder: (context, index) {
                final faq = faqs[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ExpansionTile(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: (faq['color'] as Color).withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(faq['icon'] as IconData,
                            color: faq['color'] as Color, size: 20),
                      ),
                      title: Text(faq['pregunta'] as String,
                          style: TextStyle(fontWeight: FontWeight.w600,
                              fontSize: 14, color: Color(0xFF1A237E))),
                      children: [
                        Container(
                          margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
                          padding: EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Color(0xFFF0F4FF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(faq['respuesta'] as String,
                              style: TextStyle(fontSize: 14,
                                  color: Colors.grey[700], height: 1.5)),
                        ),
                      ],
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