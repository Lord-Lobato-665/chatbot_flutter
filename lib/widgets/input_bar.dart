// lib/widgets/input_bar.dart

import 'package:flutter/material.dart';

class InputBar extends StatefulWidget {
  /// Callback que se ejecuta cuando el usuario presiona 'enviar'
  final Function(String) onSend;
  
  /// Estado de carga para deshabilitar el botón [cite: 75]
  final bool isLoading;

  const InputBar({
    super.key,
    required this.onSend,
    required this.isLoading,
  });

  @override
  State<InputBar> createState() => _InputBarState();
}

class _InputBarState extends State<InputBar> {
  // Controlador para el campo de texto
  final _textController = TextEditingController();

  void _handleSend() {
    final text = _textController.text.trim();
    // Validación: no enviar si está vacío o si está cargando [cite: 59, 75]
    if (text.isNotEmpty && !widget.isLoading) {
      widget.onSend(text);
      _textController.clear(); // Limpiar el campo después de enviar [cite: 59]
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea( // [cite: 50]
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            // Campo de texto expandido
            Expanded(
              child: TextField(
                controller: _textController,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: "Escribe tu pregunta...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                onSubmitted: (String text) {
                  _handleSend();
                },
              ),
            ),
            const SizedBox(width: 8),
            // Botón de enviar
            IconButton(
              icon: const Icon(Icons.send),
              color: Theme.of(context).primaryColor,
              // Deshabilitar el botón si está cargando [cite: 75]
              onPressed: widget.isLoading ? null : _handleSend,
            ),
          ],
        ),
      ),
    );
  }
}