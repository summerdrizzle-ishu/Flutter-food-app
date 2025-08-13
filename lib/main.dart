import 'package:flutter/material.dart';

void main() {
  runApp(FoodApp());
}

class FoodApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Roboto'),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepOrange, Colors.orangeAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("🍲 foodie ",
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    TextField(
                      controller: emailController,
                      decoration: const InputDecoration(labelText: "Email"),
                    ),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: "Password"),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => MenuPage()));
                      },
                      child: const Text("Login"),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- MENU PAGE ----------------
class MenuPage extends StatefulWidget {
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final List<Map<String, dynamic>> menu = [
    {"name": "Biryani", "price": 150, "image": "🍛"},
    {"name": "Paneer Butter Masala", "price": 120, "image": "🥘"},
    {"name": "Dosa", "price": 60, "image": "🥞"},
    {"name": "Pav Bhaji", "price": 80, "image": "🍲"},
    {"name": "Chicken Curry", "price": 170, "image": "🍗"},
    {"name": "Samosa", "price": 20, "image": "🥟"},
    {"name": "Idli", "price": 40, "image": "🍥"},
    {"name": "Chole Bhature", "price": 100, "image": "🥙"},
  ];

  double total = 0;

  void addToCart(double price) {
    setState(() {
      total += price;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
        backgroundColor: Colors.deepOrange,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
                child: Text("Total: ₹$total",
                    style: const TextStyle(fontWeight: FontWeight.bold))),
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.deepOrange],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (context, index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 2))
                ],
              ),
              child: ListTile(
                leading: Text(menu[index]["image"], style: const TextStyle(fontSize: 30)),
                title: Text(menu[index]["name"],
                    style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                subtitle: Text("₹${menu[index]["price"]}"),
                trailing: ElevatedButton(
                  onPressed: () {
                    addToCart(menu[index]["price"].toDouble());
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => QuantityPage(
                                item: menu[index]["name"],
                                price: menu[index]["price"])));
                  },
                  child: const Text("Order Now"),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ---------------- QUANTITY PAGE ----------------
class QuantityPage extends StatefulWidget {
  final String item;
  final double price;
  QuantityPage({required this.item, required this.price});

  @override
  _QuantityPageState createState() => _QuantityPageState();
}

class _QuantityPageState extends State<QuantityPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Quantity"), backgroundColor: Colors.deepOrange),
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(widget.item, style: const TextStyle(fontSize: 25)),
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton(
                onPressed: () {
                  if (quantity > 1) setState(() => quantity--);
                },
                icon: const Icon(Icons.remove_circle, size: 30)),
            Text("$quantity", style: const TextStyle(fontSize: 22)),
            IconButton(
                onPressed: () => setState(() => quantity++),
                icon: const Icon(Icons.add_circle, size: 30)),
          ]),
          const SizedBox(height: 20),
          ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => AddressPaymentPage(
                            item: widget.item,
                            total: widget.price * quantity)));
              },
              child: const Text("Next"))
        ]),
      ),
    );
  }
}

// ---------------- ADDRESS & PAYMENT PAGE ----------------
class AddressPaymentPage extends StatelessWidget {
  final String item;
  final double total;
  AddressPaymentPage({required this.item, required this.total});

  final TextEditingController addressController = TextEditingController();
  final TextEditingController paymentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Address & Payment"), backgroundColor: Colors.deepOrange),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          TextField(
            controller: addressController,
            decoration: const InputDecoration(labelText: "Enter Address"),
          ),
          TextField(
            controller: paymentController,
            decoration: const InputDecoration(labelText: "Enter Payment Method"),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => SuccessPage(item: item, total: total)));
              },
              child: const Text("Place Order"))
        ]),
      ),
    );
  }
}

// ---------------- SUCCESS PAGE ----------------
class SuccessPage extends StatelessWidget {
  final String item;
  final double total;
  SuccessPage({required this.item, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.check_circle, color: Colors.white, size: 100),
          const SizedBox(height: 20),
          Text("Order Placed Successfully!", style: TextStyle(fontSize: 24, color: Colors.white)),
          Text("Item: $item", style: const TextStyle(fontSize: 18)),
          Text("Total: ₹$total", style: const TextStyle(fontSize: 18)),
        ]),
      ),
    );
  }
}
