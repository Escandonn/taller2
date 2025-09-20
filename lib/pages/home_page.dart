import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// HomePage muestra un GridView, un TabBar y un ExpansionTile.
/// Desde aquí se navega hacia la pantalla de detalles con diferentes
/// métodos de go_router: go, push y replace.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> items = List.generate(6, (i) => "Item ${i + 1}");

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pantalla Principal"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.grid_on), text: "Grid"),
            Tab(icon: Icon(Icons.info), text: "Info"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // --- TAB 1: GRIDVIEW ---
          GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              return GestureDetector(
                onTap: () {
                  // Paso de parámetro al DetailPage
                  context.push('/detail/$item');
                },
                child: Card(
                  elevation: 4,
                  child: Center(
                    child: Text(item,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
              );
            },
          ),

          // --- TAB 2: EXPANSION TILE ---
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                "Ejemplo de tercer widget: ExpansionTile",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ExpansionTile(
                title: const Text("¿Qué diferencia hay entre go, push y replace?"),
                children: const [
                  ListTile(
                    title: Text(
                      "• go() → Reemplaza toda la ruta actual. No se puede volver atrás.\n"
                          "• push() → Añade una pantalla sobre la pila. Sí se puede volver atrás.\n"
                          "• replace() → Reemplaza la pantalla actual. No crea historial extra.",
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => context.go('/detail/DesdeGo'),
                child: const Text("Ir con go()"),
              ),
              ElevatedButton(
                onPressed: () => context.push('/detail/DesdePush'),
                child: const Text("Ir con push()"),
              ),
              ElevatedButton(
                onPressed: () => context.replace('/detail/DesdeReplace'),
                child: const Text("Ir con replace()"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
