import 'package:flutter/material.dart';

class ComponentsPage extends StatelessWidget {
  const ComponentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Componentes'),
        backgroundColor: Colors.deepPurple.shade200,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '1 - Card',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Card(
              elevation: 2,
              color: Colors.deepPurple.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Texto de exemplo.',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '2 - Container',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Container(
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple, width: 2),
              ),
              child: const Text(
                'Exemplo Container com borda e espaçamento',
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '3 - ListView',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: List.generate(
                  6,
                  (index) => Container(
                    width: 100,
                    margin: const EdgeInsets.all(8),
                    alignment: Alignment.center,
                    color: Colors.deepPurple.shade200,
                    child: Text('Item ${index + 1}'),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '4 - GridView',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              physics: const NeverScrollableScrollPhysics(),
              children: List.generate(
                6,
                (index) => Card(
                  color: Colors.deepPurple.shade100,
                  child: Center(child: Text('Grid ${index + 1}')),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '5 - Stack',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Container(
              height: 150,
              color: Colors.deepPurple.shade50,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 150,
                    height: 100,
                    color: Colors.deepPurple.shade200,
                  ),
                  const Positioned(
                    top: 20,
                    child: Icon(Icons.star, size: 40, color: Colors.white),
                  ),
                  const Text('Stack exemplo'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '6 - ConstrainedBox',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: 200,
                  maxWidth: 250,
                  minHeight: 80,
                  maxHeight: 100,
                ),
                child: Container(
                  color: Colors.deepPurple.shade200,
                  alignment: Alignment.center,
                  child: const Text(
                    'Tamanho limitado',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              '7 - Scroll',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Container(
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.deepPurple),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: List.generate(
                    20,
                    (index) => Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Text('Linha ${index + 1}'),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}