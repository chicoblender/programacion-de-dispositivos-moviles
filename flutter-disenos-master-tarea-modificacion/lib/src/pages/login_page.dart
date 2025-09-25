import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _controller = TextEditingController();
  String? _error;

  Future<void> _login() async {
    final nombre = _controller.text.trim();
    if (nombre.isEmpty) {
      setState(() { _error = 'Por favor ingresa tu nombre.'; });
      return;
    }
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('usuario', nombre);
    } catch (_) {}
    Navigator.pushReplacementNamed(context, 'inicio');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Iniciar sesión')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bienvenido, por favor ingresa tu nombre para continuar', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Nombre',
                errorText: _error,
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              child: Text('Entrar'),
            ),
          ],
        ),
      ),
    );
  }
}
