
import 'package:flutter/material.dart';
import '../widgets/text_input_widget.dart';
import '../widgets/check_button_widget.dart';
import '../widgets/result_widget.dart';

class PalindromeScreen extends StatelessWidget {
  const PalindromeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verificador de Palíndromos'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Escribe una palabra o frase para ver si es un palíndromo.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            SizedBox(height: 24),
            TextInputWidget(),
            SizedBox(height: 20),
            ResultWidget(),
            SizedBox(height: 20),
            CheckButton(),
          ],
        ),
      ),
    );
  }
}
