import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Convertidor a Binario',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ConvertidorBinario(),
    );
  }
}

class ConvertidorBinario extends StatefulWidget {
  const ConvertidorBinario({super.key});

  @override
  State<ConvertidorBinario> createState() => _ConvertidorBinarioState();
}

class _ConvertidorBinarioState extends State<ConvertidorBinario> {
  final TextEditingController _controller = TextEditingController();
  String _resultado = '';

  void _convertir() {
    final texto = _controller.text;

    if (texto.isEmpty) {
      setState(() {
        _resultado = 'Ingrese un número';
      });
      return;
    }

    final numero = int.tryParse(texto);

    if (numero == null || numero < 0) {
      setState(() {
        _resultado = 'Número inválido';
      });
      return;
    }

    setState(() {
      _resultado = numero.toRadixString(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertidor Decimal a Binario'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese un número decimal',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ejemplo: 10',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convertir,
              child: const Text('Convertir a Binario'),
            ),
            const SizedBox(height: 30),
            const Text(
              'Resultado:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              _resultado,
              style: const TextStyle(fontSize: 24, color: Colors.deepPurple),
            ),
          ],
        ),
      ),
    );
  }
}
