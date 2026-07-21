import 'package:flutter/material.dart';

void main() {
  runApp(const JavaApp());
}

class JavaApp extends StatelessWidget {
  const JavaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Java Coffee',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.brown[700],
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        colorScheme: ColorScheme.dark(
          primary: Colors.brown[400]!,
          secondary: Colors.orange[300]!,
          surface: const Color(0xFF2C2C2C),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const JavaHome(),
      },
    );
  }
}

class CoffeeItem {
  final String name;
  final String description;
  final double price;
  final String icon;

  CoffeeItem({
    required this.name,
    required this.description,
    required this.price,
    required this.icon,
  });
}

class JavaHome extends StatefulWidget {
  const JavaHome({super.key});

  @override
  State<JavaHome> createState() => _JavaHomeState();
}

class _JavaHomeState extends State<JavaHome> {
  final List<CoffeeItem> coffees = [
    CoffeeItem(name: 'Espresso', description: 'Strong and bold.', price: 3.50, icon: '☕'),
    CoffeeItem(name: 'Cappuccino', description: 'Espresso with steamed milk foam.', price: 4.50, icon: '☕'),
    CoffeeItem(name: 'Latte', description: 'Smooth espresso with hot milk.', price: 4.00, icon: '☕'),
    CoffeeItem(name: 'Americano', description: 'Espresso topped with hot water.', price: 3.00, icon: '☕'),
    CoffeeItem(name: 'Mocha', description: 'Chocolate flavored latte.', price: 5.00, icon: '☕'),
    CoffeeItem(name: 'Cold Brew', description: 'Steeped cold for 24 hours.', price: 4.75, icon: '🧊'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('The Java Shop', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Cart is empty.')),
              );
            },
          )
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int crossAxisCount = constraints.maxWidth > 800 ? 4 : (constraints.maxWidth > 500 ? 3 : 2);
          
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Find the best\nJava for you',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Search your java...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Theme.of(context).colorScheme.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: coffees.length,
                      itemBuilder: (context, index) {
                        final coffee = coffees[index];
                        return _buildCoffeeCard(coffee);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCoffeeCard(CoffeeItem coffee) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Text(
                coffee.icon,
                style: const TextStyle(fontSize: 64),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            coffee.name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            coffee.description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[400],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${coffee.price.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.add, color: Colors.white, size: 20),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('\${coffee.name} added to cart!')),
                    );
                  },
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  padding: EdgeInsets.zero,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
