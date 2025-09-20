import 'package:flutter/material.dart';

/// DetailPage: muestra un valor recibido como parámetro
/// y registra el ciclo de vida de un StatefulWidget.
class DetailPage extends StatefulWidget {
  final String item;

  const DetailPage({super.key, required this.item, required String bodegaId});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  int counter = 0;

  /// Se llama **una sola vez** cuando el widget es insertado en el árbol.
  @override
  void initState() {
    super.initState();
    print("👉 initState(): Se ejecuta al crear el widget. Ideal para inicializar datos.");
  }

  /// Se llama cuando las dependencias de InheritedWidgets cambian.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    print("👉 didChangeDependencies(): Se ejecuta después de initState() y cuando cambian dependencias.");
  }

  /// Se llama cada vez que el widget necesita dibujarse.
  @override
  Widget build(BuildContext context) {
    print("👉 build(): Se ejecuta cada vez que la UI se redibuja.");
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pantalla de Detalle"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Parámetro recibido: ${widget.item}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              "Contador: $counter",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  counter++;
                });
                print("👉 setState(): Ejecutado, actualiza el estado y vuelve a llamar a build().");
              },
              child: const Text("Incrementar contador"),
            ),
          ],
        ),
      ),
    );
  }

  /// Se llama cuando el widget se elimina permanentemente del árbol.
  @override
  void dispose() {
    print("👉 dispose(): Se ejecuta al destruir el widget. Ideal para liberar recursos.");
    super.dispose();
  }
}
