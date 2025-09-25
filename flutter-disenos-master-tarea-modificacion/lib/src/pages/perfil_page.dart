import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PerfilPage extends StatelessWidget {
  Future<String> _getUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    final usuario = prefs.getString('usuario');
    if (usuario == null || usuario.trim().isEmpty) {
      return 'Invitado';
    }
    return usuario;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Perfil')),
      body: FutureBuilder<String>(
        future: _getUsuario(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Center(child: CircularProgressIndicator());
          }
          final usuario = snapshot.data ?? 'Invitado';
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.person, size: 80),
                SizedBox(height: 20),
                Text('Usuario: $usuario', style: TextStyle(fontSize: 20)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Volver'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
