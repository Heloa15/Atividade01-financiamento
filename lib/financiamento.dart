import 'package:flutter/material.dart';
import 'dart:math';

class Financiamento extends StatefulWidget {
  const Financiamento({super.key});

  @override
  State<Financiamento> createState() => _FinanciamentoState();
}

class _FinanciamentoState extends State<Financiamento> {
  double valor = 0.0;
  double taxa = 0.0;
  int parcelas = 0;
  double taxasExtras = 0.0;

  double calcularParcela() {
    double i = taxa / 100;

    if (i == 0 || parcelas == 0) return 0;

    double pmt =
        valor * (i * pow(1 + i, parcelas)) / (pow(1 + i, parcelas) - 1);

    return pmt;
  }

  double calcularTotal() {
    return (calcularParcela() * parcelas) + taxasExtras;
  }

  void resultado() {
    if (mounted) {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          backgroundColor: Colors.orange[50],
          title: const Text(
            "Resultado",
            style: TextStyle(color: Colors.orange),
          ),
          content: Text(
            "Valor da parcela: R\$ ${calcularParcela().toStringAsFixed(2)}\n"
            "Valor total: R\$ ${calcularTotal().toStringAsFixed(2)}",
            style: const TextStyle(color: Colors.black87),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK", style: TextStyle(color: Colors.orange)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: Colors.orange[50],
          image: DecorationImage(
            image: const AssetImage("assets/fundo.webp"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.orange.withOpacity(0.3),
              BlendMode.dstATop,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 30.0,
            children: [
              const Center(
                child: Text(
                  "Simulador de Financiamento",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.orange,
                  ),
                ),
              ),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Valor do financiamento",
                  labelStyle: TextStyle(color: Colors.orange),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  valor = double.tryParse(value) ?? 0;
                },
              ),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Taxa de juros (%)",
                  labelStyle: TextStyle(color: Colors.orange),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  taxa = double.tryParse(value) ?? 0;
                },
              ),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Número de parcelas",
                  labelStyle: TextStyle(color: Colors.orange),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  parcelas = int.tryParse(value) ?? 0;
                },
              ),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Taxas adicionais",
                  labelStyle: TextStyle(color: Colors.orange),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  taxasExtras = double.tryParse(value) ?? 0;
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () => resultado(),
                    child: const Text("Calcular"),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Sair"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
