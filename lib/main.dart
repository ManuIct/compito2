import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    print("Build: MyApp (StatelessWidget)");

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Compito Lezione 3',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CatalogoPage(),
    );
  }
}

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key});

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  int _contatorePreferiti = 0;

  final List<String> _prodotti = List.generate(6, (index) => "Prodotto ${index + 1}");
  @override
  Widget build(BuildContext context) {

    print("--- BUILD: _CatalogoPageState (StatefulWidget) -> Rebuild in corso! ---");
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store Digitale'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "I nostri articoli",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    const Icon(Icons.favorite, color: Colors.red),
                    const SizedBox(width: 5),
                    Text(
                      "$_contatorePreferiti",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.85,
              ),
              itemCount: _prodotti.length,
              itemBuilder: (context, index) {
               
                return Stack(
                  children: [
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.shopping_bag, size: 50, color: Colors.blue),
                            const SizedBox(height: 10),
                            Text(_prodotti[index], style: const TextStyle(fontSize: 16)),
                            const SizedBox(height: 10),
                            
                            ElevatedButton.icon(
                              onPressed:() {
                                setState(() {
                                  _contatorePreferiti++;
                                });
                              }, 
                              icon: const Icon(Icons.add, size: 16),
                              label: const Text("Prendi"),
                              ),
                          ],
                        ),
                        ),
                    ),
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          "NEW",
                          style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}