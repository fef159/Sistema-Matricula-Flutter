import 'package:flutter/material.dart';
import '../models/alumno.dart';
import 'registrar_alumno_screen.dart';

class ListarAlumnosScreen extends StatefulWidget {
  @override
  _ListarAlumnosScreenState createState() => _ListarAlumnosScreenState();
}

class _ListarAlumnosScreenState extends State<ListarAlumnosScreen> {
  final List<Color> _avatarColors = [
    Color(0xFF5C6BC0), Color(0xFF26A69A), Color(0xFF42A5F5),
    Color(0xFFEF6C00), Color(0xFFAB47BC), Color(0xFF66BB6A),
  ];

  void _eliminar(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(children: [
          Icon(Icons.warning_amber_rounded, color: Colors.red),
          SizedBox(width: 8),
          Text('¿Eliminar alumno?'),
        ]),
        content: Text(
            '¿Estás seguro de que deseas eliminar a ${alumnosList[index].nombre} ${alumnosList[index].apellido}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() => alumnosList.removeAt(index));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(children: [
                    Icon(Icons.delete_outline, color: Colors.white),
                    SizedBox(width: 8),
                    Text('Alumno eliminado'),
                  ]),
                  backgroundColor: Colors.red[700],
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Alumnos'),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${alumnosList.length} alumnos',
                    style: TextStyle(color: Colors.white, fontSize: 13)),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(context,
              MaterialPageRoute(builder: (_) => RegistrarAlumnoScreen()));
          setState(() {});
        },
        icon: Icon(Icons.person_add_rounded),
        label: Text('Agregar'),
        backgroundColor: Color(0xFF1565C0),
      ),
      body: alumnosList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                        color: Color(0xFFE3F2FD), shape: BoxShape.circle),
                    child: Icon(Icons.people_outline_rounded,
                        size: 56, color: Color(0xFF1565C0)),
                  ),
                  SizedBox(height: 20),
                  Text('Sin alumnos registrados',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600,
                          color: Color(0xFF1A237E))),
                  SizedBox(height: 8),
                  Text('Presiona el botón para agregar uno',
                      style: TextStyle(fontSize: 13, color: Colors.grey[500])),
                ],
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 80),
              itemCount: alumnosList.length,
              itemBuilder: (context, index) {
                final a = alumnosList[index];
                final color = _avatarColors[index % _avatarColors.length];
                return Container(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(14),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 26,
                            backgroundColor: color.withOpacity(0.15),
                            child: Text(a.nombre[0].toUpperCase(),
                                style: TextStyle(color: color,
                                    fontWeight: FontWeight.bold, fontSize: 18)),
                          ),
                          SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${a.nombre} ${a.apellido}',
                                    style: TextStyle(fontWeight: FontWeight.w600,
                                        fontSize: 15, color: Color(0xFF1A237E))),
                                SizedBox(height: 4),
                                Row(children: [
                                  _Chip('DNI: ${a.dni}', Color(0xFF5C6BC0)),
                                  SizedBox(width: 6),
                                  _Chip(a.grado, Color(0xFF26A69A)),
                                ]),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () async {
                                  await Navigator.push(context,
                                    MaterialPageRoute(builder: (_) =>
                                        RegistrarAlumnoScreen(
                                            alumnoEditar: a, index: index)));
                                  setState(() {});
                                },
                                child: Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                      color: Color(0xFFE3F2FD),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Icon(Icons.edit_rounded,
                                      color: Color(0xFF1565C0), size: 18),
                                ),
                              ),
                              SizedBox(height: 6),
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () => _eliminar(index),
                                child: Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                      color: Color(0xFFFFEBEE),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Icon(Icons.delete_rounded,
                                      color: Colors.red, size: 18),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500)),
    );
  }
}