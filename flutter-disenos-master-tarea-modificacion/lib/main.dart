import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:disenos/src/pages/basico_page.dart';
import 'package:disenos/src/pages/scroll_page.dart';
import 'package:disenos/src/pages/botones_page.dart';
import 'package:disenos/src/pages/inicio_page.dart';
import 'package:disenos/src/pages/perfil_page.dart';
import 'package:disenos/src/pages/ajustes_page.dart';
import 'package:disenos/src/pages/ayuda_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:disenos/src/pages/login_page.dart';


void main() => runApp(MyApp());
 
class MyApp extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle( SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.transparent
    ));


    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diseños',
      initialRoute: 'inicio',
      routes: {
        'login'   : (BuildContext context ) => LoginPage(),
        'inicio'  : (BuildContext context ) => InicioPage(),
        'perfil'  : (BuildContext context ) => PerfilPage(),
        'ajustes' : (BuildContext context ) => AjustesPage(),
        'ayuda'   : (BuildContext context ) => AyudaPage(),
        'basico'  : (BuildContext context ) => BasicoPage(),
        'scroll'  : (BuildContext context ) => ScrollPage(),
        'botones' : (BuildContext context ) => BotonesPage(),
      },
      locale: const Locale('es', 'ES'),
      supportedLocales: const [Locale('es', 'ES'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );

  }

  Future<String?> _getUsuario() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('usuario');
    } catch (_) {
      return null;
    }
// ...existing code...
  }

}