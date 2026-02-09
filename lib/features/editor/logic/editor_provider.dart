import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class EditorProvider extends ChangeNotifier {
  // Aquí guardamos la ecuación actual (Por defecto una simple)
  String _equation = 'x^2';
  bool _isValid = true;

  // Getters para que la UI pueda leer los datos
  String get equation => _equation;
  bool get isValid => _isValid;

  // Función para procesar lo que escribe el usuario
  void updateEquation(String input) {
    _equation = input;
    _validateEquation();
    notifyListeners(); // ¡Avisa a la pantalla que hay cambios!
  }

  // Verifica si la fórmula es matemática válida usando la librería math_expressions
  void _validateEquation() {
    try {
      if (_equation.isEmpty) {
        _isValid = false;
        return;
      }
      
      // Intentamos "parsear" (entender) la fórmula
      final parser = GrammarParser();
      parser.parse(_equation);

      
      // Si no explota el código arriba, es válida
      _isValid = true;
    } catch (e) {
      _isValid = false;
    }
  }
}