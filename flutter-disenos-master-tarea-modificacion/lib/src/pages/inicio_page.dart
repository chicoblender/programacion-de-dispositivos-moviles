import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class InicioPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inicio')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Inicio'),
              onTap: () => Navigator.pushReplacementNamed(context, 'inicio'),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Perfil'),
              onTap: () => Navigator.pushNamed(context, 'perfil'),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Ajustes'),
              onTap: () => Navigator.pushNamed(context, 'ajustes'),
            ),
            ListTile(
              leading: Icon(Icons.help_outline),
              title: Text('Ayuda'),
              onTap: () => Navigator.pushNamed(context, 'ayuda'),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Cerrar sesión'),
              onTap: () async {
                Navigator.pop(context);
                try {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.remove('usuario');
                } catch (_) {}
                Navigator.pushReplacementNamed(context, 'login');
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bienvenido a la aplicación de diseños', style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, 'perfil'),
              child: Text('Ir a Perfil'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, 'ajustes'),
              child: Text('Ir a Ajustes'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, 'ayuda'),
              child: Text('Ayuda'),
            ),
          ],
        ),
      ),
    );
  }
}
