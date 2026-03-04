import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Calculadora IMC'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  TextEditingController controllerPeso = TextEditingController();
  TextEditingController controllerAltura = TextEditingController();
  String resultadoIMC = "";

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,

        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              const Text('Calculadora de IMC'),
              const SizedBox(height: 16),
              TextFormField(
                keyboardType: TextInputType.numberWithOptions(),
                controller: controllerPeso,
                inputFormatters: [],
                decoration: const InputDecoration(
                  labelText: "Peso",
                  hintText: "Digite seu peso",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16.0)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                keyboardType: TextInputType.numberWithOptions(),
                controller: controllerAltura,
                inputFormatters: [],
                decoration: const InputDecoration(
                  labelText: "Altura",
                  hintText: "Digite sua altura",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16.0)),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                resultadoIMC,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 200,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      final peso = double.tryParse(
                        controllerPeso.text.replaceAll(",", "."),
                      );
                      final altura = double.tryParse(
                        controllerAltura.text.replaceAll(",", "."),
                      );
                      if (peso == null ||
                          altura == null ||
                          peso <= 0 ||
                          altura <= 0) {
                        resultadoIMC = "Informe valores validos";
                      } else {
                        double numAuxiliar = peso / (altura * altura);
                        String classificacao;
                        if (numAuxiliar <= 18.5) {
                          classificacao = 'Abaixo do peso';
                        } else if (numAuxiliar >= 18.6 && numAuxiliar <= 24.9) {
                          classificacao = 'Peso Ideal';
                        } else if (numAuxiliar >= 25 && numAuxiliar < 29.9) {
                          classificacao = 'Levemente acima do peso';
                        } else if (numAuxiliar >= 30 && numAuxiliar <= 34.9) {
                          classificacao = 'Obesidade grau I';
                        } else if (numAuxiliar >= 35 && numAuxiliar <= 39.9) {
                          classificacao = 'Obesiade grau II (severa)';
                        } else {
                          classificacao = 'Obesiade grau III (mórbida)';
                        }
                        resultadoIMC =
                            '${numAuxiliar.toStringAsFixed(2)} - $classificacao';
                      }
                    });
                  },
                  child: const Text("Calcular"),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            controllerPeso.clear();
            controllerAltura.clear();
            resultadoIMC = "";
          });
        },
        tooltip: 'Limpar',
        child: const Icon(Icons.delete),
      ),
    );
  }
}
