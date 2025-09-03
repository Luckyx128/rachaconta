import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double total = 0;
  double taxa = 0;
  int pessoas = 0;
  double conta = 0;

  TextEditingController contaController = TextEditingController();
  TextEditingController pessoasController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Racha Conta'),
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: contaController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    labelText: 'Total da conta',
                  ),
                  style: TextStyle(fontSize: 18),
                  validator: (valor) {
                    if (valor == '' || valor == null) {
                      return "Campo obrigatório";
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'Taxa de serviços %: ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Slider(
                      value: taxa,
                      min: 0,
                      max: 10,
                      divisions: 10,
                      label: 'Taxa %',
                      activeColor: Colors.orange,
                      inactiveColor: Colors.grey,
                      onChanged: (double value) {
                        setState(() {
                          taxa = value;
                        });
                      },
                    ),
                  ],
                ),
                TextFormField(
                  controller: pessoasController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    labelText: 'Qtd de pessoas',
                  ),
                  style: TextStyle(fontSize: 18),
                  validator: (valor) {
                    if (valor == '' || valor == null) {
                      return "Campo obrigatório";
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        calcular(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    child: Text('Calcular', style: TextStyle(fontSize: 18)),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Total por pessoa: R\$ $total',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void calcular(BuildContext context) {
    return setState(() {
      conta = double.parse(contaController.text);
      pessoas = int.parse(pessoasController.text);
      total = conta * (1 + taxa / 100) / pessoas;
      total = double.parse(total.toStringAsFixed(2));
      contaController.clear();
      pessoasController.clear();
      taxa = 0;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Total por pessoa'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("O tatal da conta: R\$ $conta"),
              Text("A taxa de serviços: $taxa %"),
              Text("A quantidade de pessoas: $pessoas"),
              Text("O total por pessoa: R\$ $total"),
              Text(
                "O total da conta com taxa: R\$ ${conta * (1 + taxa / 100)}",
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Fechar'),
            ),
          ],
        ),
      );
    });
  }
}
