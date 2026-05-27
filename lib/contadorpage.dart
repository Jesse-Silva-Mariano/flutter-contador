import 'package:flutter/material.dart';

class ContadorPage extends StatefulWidget {
  const ContadorPage({super.key});

  @override
  State<ContadorPage> createState() => _ContadorPageState();
}

class _ContadorPageState extends State<ContadorPage> {
  int contador = 0;

  void somar() {
    setState(() {
      contador++;
    });
  }

  void subtrair() {
    setState(() {
      contador--;
    });
  }

  void multiplicarPor2() {
    setState(() {
      contador *= 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$contador',
              style: const TextStyle(fontSize: 48),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: subtrair,
                  child: const Text('-'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: somar,
                  child: const Text('+'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: multiplicarPor2,
                  child: const Text('x2'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}