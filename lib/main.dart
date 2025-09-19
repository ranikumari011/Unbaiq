import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const RestaurantHome(),
    );
  }
}


class RestaurantHome extends StatefulWidget {
  const RestaurantHome({super.key});

  @override
  State<RestaurantHome> createState() => _RestaurantHomeState();
}

class _RestaurantHomeState extends State<RestaurantHome> {
  int cartCount = 0;

  final List<Map<String, dynamic>> products = [
    {"name": "Veg Burger", "price": 120, "image": "assets/image/download.jpg"},
    {"name": "Cheese Burger", "price": 150, "image": "assets/image/download.jpg"},
    {"name": "Chicken Burger", "price": 180, "image": "assets/image/download.jpg"},
    {"name": "Paneer Burger", "price": 160, "image": "assets/image/download.jpg"},
    {"name": "Paneer Burger", "price": 160, "image": "assets/image/download.jpg"},
    {"name": "Paneer Burger", "price": 160, "image": "assets/image/download.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurant Menu"),
        backgroundColor: Colors.orange,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(product["image"], height: size.height * 0.1),
                const SizedBox(height: 8),
                Text(
                  product["name"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "₹${product["price"]}",
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () async {
                    final qty = await showDialog<int>(
                      context: context,
                      builder: (_) => BurgerPopup(product: product),
                    );

                    if (qty != null && qty > 0) {
                      setState(() {
                        cartCount += qty;
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text("Add", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: Transform.translate(
        offset: const Offset(0, -45),
        child: Container(
          height: 60,
          padding: const EdgeInsets.all(16),
          color: Colors.orange,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$cartCount item(s) added",
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              ElevatedButton(
                onPressed: cartCount > 0 ? () {} : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.orange,
                ),
                child: const Text(
                  "Checkout",
                  style: TextStyle(color: Colors.orange),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BurgerPopup extends StatefulWidget {
  final Map<String, dynamic> product;
  const BurgerPopup({super.key, required this.product});

  @override
  State<BurgerPopup> createState() => _BurgerPopupState();
}

class _BurgerPopupState extends State<BurgerPopup> {
  int quantity = 1;
  final TextEditingController requestController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🔹 First image + name + price
              Column(
                children: [
                  Image.asset(
                    widget.product["image"],
                    height: size.height * 0.12,
                    width: size.width * 0.25,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.product["name"],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "₹${widget.product["price"]}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(width: 20),

              // 🔹 Second image + name + price
              Column(
                children: [
                  Image.asset(
                    widget.product["image"],
                    height: size.height * 0.12,
                    width: size.width * 0.25,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.product["name"],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "₹${widget.product["price"]}",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          TextField(
            controller: requestController,
            decoration: InputDecoration(
              hintText: "Any request? (extra cheese, less spicy)",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const SizedBox(height: 15),

          /// Quantity row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  if (quantity > 1) {
                    setState(() => quantity--);
                  }
                },
                icon: const Icon(Icons.remove_circle, color: Colors.red),
              ),
              Text(
                "$quantity",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () => setState(() => quantity++),
                icon: const Icon(Icons.add_circle, color: Colors.green),
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, quantity);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text("Add Item ₹${widget.product["price"] * quantity}"),
        ),
      ],
    );
  }
}
