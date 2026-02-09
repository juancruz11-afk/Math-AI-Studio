import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Estas serán las pantallas principales de tu app
  static const List<Widget> _widgetOptions = <Widget>[
    Center(child: Text('Aquí irá el Editor de Fórmulas')), // Índice 0
    Center(child: Text('Aquí irá el Visualizador 3D')),   // Índice 1
    Center(child: Text('Aquí irá el Chat con IA')),       // Índice 2
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Math AI Studio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      
      // Barra de navegación inferior
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.functions),
            label: 'Editor',
          ),
          NavigationDestination(
            icon: Icon(Icons.view_in_ar), // Icono 3D
            label: 'Gráficos',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Asistente IA',
          ),
        ],
      ),
    );
  }
}