import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo Virtual',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {'/': (_) => HomeScreen(), '/catalogo': (_) => CatalogScreen()},
      theme: ThemeData(primarySwatch: Colors.teal),
    );
  }
}

/// Pantalla de inicio con texto y botón "Ingresar"
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar opcional
      appBar: AppBar(title: Text('Inicio')),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Bienvenido a mi catálogo virtual',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  // Navega a la pantalla del catálogo
                  Navigator.pushNamed(context, '/catalogo');
                },
                child: Text('Ingresar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pantalla catálogo con TabBar "Damas" y "Caballeros"
class CatalogScreen extends StatelessWidget {
  // helper para abrir el contenido de un archivo .txt y mostrarlo en un diálogo
  Future<void> _mostrarDescripcion(
    BuildContext context,
    String assetPath,
  ) async {
    try {
      final contenido = await rootBundle.loadString(assetPath);
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Descripción'),
          content: SingleChildScrollView(child: Text(contenido)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cerrar'),
            ),
          ],
        ),
      );
    } catch (e) {
      // En caso de error al cargar el asset
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al cargar la descripción: $e')),
      );
    }
  }

  // widget que genera la vista de producto con imagen y botón descripción
  Widget buildProductView(
    BuildContext context,
    String imageAsset,
    String descAsset,
    String title,
  ) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Center(
        child: SingleChildScrollView(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen del producto
              Container(
                width: 150,
                height: 150,
                child: Image.asset(imageAsset, fit: BoxFit.cover),
              ),
              SizedBox(width: 16),
              // Columna con info y botón para cargar descripción desde .txt
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aquí va una breve introducción o nombre del producto.',
                    ),
                    SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => _mostrarDescripcion(context, descAsset),
                      child: Text('Descripción'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Catálogo'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Damas'),
              Tab(text: 'Caballeros'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Pestaña Damas
            buildProductView(
              context,
              'assets/images/damas.jpeg',
              'assets/descripciones/damas.txt',
              'Producto - Damas',
            ),
            // Pestaña Caballeros
            buildProductView(
              context,
              'assets/images/caballeros.jpeg',
              'assets/descripciones/caballeros.txt',
              'Producto - Caballeros',
            ),
          ],
        ),
        // Botón inferior que regresa a la pantalla de inicio
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(12),
          child: ElevatedButton(
            onPressed: () =>
                Navigator.popUntil(context, ModalRoute.withName('/')),
            child: Text('Regresar a Inicio'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ),
    );
  }
}
