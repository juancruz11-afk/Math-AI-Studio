import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../logic/editor_provider.dart';

class EditorScreen extends StatelessWidget {
  const EditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuchamos al provider para saber si la ecuación es válida
    final isValid = context.select((EditorProvider p) => p.isValid);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Ingresa tu función',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            'Ejemplos: x^2, sin(x), x + y',
            style: TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          
          // --- CAMPO DE TEXTO ---
          TextField(
            onChanged: (value) {
              // Cada vez que escribes, actualizamos el Provider
              context.read<EditorProvider>().updateEquation(value);
            },
            decoration: InputDecoration(
              hintText: 'Ej. x^2 + 2*x',
              filled: true,
              fillColor: Colors.grey[100],
              prefixIcon: const Icon(Icons.functions),
              // Borde rojo si hay error, azul si está bien
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: isValid ? theme.primaryColor : Colors.red,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: isValid ? theme.primaryColor : Colors.red,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              errorText: isValid ? null : 'Fórmula inválida',
            ),
            style: const TextStyle(fontSize: 20, fontFamily: 'monospace'),
          ),
          
          const SizedBox(height: 20),
          
          // --- BOTÓN DE ACCIÓN ---
          ElevatedButton.icon(
            onPressed: isValid 
                ? () {
                    // Aquí luego mandaremos a graficar
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('¡Ecuación lista para graficar!')),
                    );
                  } 
                : null, // Se desactiva si la fórmula está mal
            icon: const Icon(Icons.play_arrow),
            label: const Text('GRAFICAR'),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}