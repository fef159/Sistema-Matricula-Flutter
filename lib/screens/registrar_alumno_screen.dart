import 'package:flutter/material.dart';
import '../models/alumno.dart';

class RegistrarAlumnoScreen extends StatefulWidget {
  final Alumno? alumnoEditar;
  final int? index;

  const RegistrarAlumnoScreen({this.alumnoEditar, this.index});

  @override
  _RegistrarAlumnoScreenState createState() => _RegistrarAlumnoScreenState();
}

class _RegistrarAlumnoScreenState extends State<RegistrarAlumnoScreen> {
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _dniCtrl = TextEditingController();
  final _gradoCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.alumnoEditar != null) {
      _nombreCtrl.text = widget.alumnoEditar!.nombre;
      _apellidoCtrl.text = widget.alumnoEditar!.apellido;
      _dniCtrl.text = widget.alumnoEditar!.dni;
      _gradoCtrl.text = widget.alumnoEditar!.grado;
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _dniCtrl.dispose();
    _gradoCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    if (_nombreCtrl.text.isEmpty || _apellidoCtrl.text.isEmpty ||
        _dniCtrl.text.isEmpty || _gradoCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(children: [
            Icon(Icons.warning_amber_rounded, color: Colors.white),
            SizedBox(width: 8),
            Text('Completa todos los campos'),
          ]),
          backgroundColor: Colors.orange[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
      return;
    }

    final alumno = Alumno(
      nombre: _nombreCtrl.text.trim(),
      apellido: _apellidoCtrl.text.trim(),
      dni: _dniCtrl.text.trim(),
      grado: _gradoCtrl.text.trim(),
    );

    if (widget.index != null) {
      alumnosList[widget.index!] = alumno;
    } else {
      alumnosList.add(alumno);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(children: [
          Icon(Icons.check_circle_outline, color: Colors.white),
          SizedBox(width: 8),
          Text(widget.index != null
              ? 'Alumno actualizado correctamente'
              : 'Alumno registrado correctamente'),
        ]),
        backgroundColor: Colors.green[700],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.alumnoEditar != null;

    return Scaffold(
      appBar: AppBar(title: Text(esEdicion ? 'Editar Alumno' : 'Registrar Alumno')),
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
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                        color: Colors.white24, shape: BoxShape.circle),
                    child: Icon(
                        esEdicion ? Icons.edit_rounded : Icons.person_add_rounded,
                        color: Colors.white, size: 32),
                  ),
                  SizedBox(height: 8),
                  Text(esEdicion ? 'Editar datos del alumno' : 'Nuevo alumno',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Datos personales',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                              color: Color(0xFF1565C0))),
                      SizedBox(height: 16),
                      TextField(
                        controller: _nombreCtrl,
                        decoration: InputDecoration(labelText: 'Nombre',
                            prefixIcon: Icon(Icons.person_outline)),
                      ),
                      SizedBox(height: 14),
                      TextField(
                        controller: _apellidoCtrl,
                        decoration: InputDecoration(labelText: 'Apellido',
                            prefixIcon: Icon(Icons.person_outline)),
                      ),
                      SizedBox(height: 14),
                      TextField(
                        controller: _dniCtrl,
                        decoration: InputDecoration(labelText: 'DNI',
                            prefixIcon: Icon(Icons.badge_outlined)),
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 14),
                      TextField(
                        controller: _gradoCtrl,
                        decoration: InputDecoration(labelText: 'Grado',
                            prefixIcon: Icon(Icons.school_outlined)),
                      ),
                      SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: _guardar,
                          icon: Icon(esEdicion ? Icons.save_rounded : Icons.check_rounded),
                          label: Text(esEdicion ? 'ACTUALIZAR' : 'GUARDAR'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}