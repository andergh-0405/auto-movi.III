import 'package:app_12/main.dart';
import 'package:flutter/material.dart';

class Detallesscreen extends StatelessWidget {
  const Detallesscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: formulario(),
    );
  }
}

class formulario extends StatefulWidget {
  const formulario({super.key});

  @override
  State<formulario> createState() => _formularioState();
}

class _formularioState extends State<formulario> {

  late final argumentos = ModalRoute.of(context)!.settings.arguments as Map;

  late TextEditingController placa;
  late TextEditingController marca;
  late TextEditingController precio;


  @override
  Widget build(BuildContext context) {
    return (Center(
      child: Container(
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: placa,enabled: false,),
            TextField(controller: marca),
            TextField(
              controller: precio,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.password_outlined),
                
              ),
            ),

            ElevatedButton(
              onPressed: () => editar(placa, marca, precio),
              child: Text("Actualizar"),
            ),

           
          ],
        ),
      ),
    ));
  }
}

Future<void> editar(placa, marca, precio) async {
   await supabase
  .from('auto')
  .update({
     'marca': marca,
     'precio':precio
    })
  .eq('placa', placa);
}