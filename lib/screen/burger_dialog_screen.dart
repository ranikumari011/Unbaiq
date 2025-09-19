import 'package:flutter/material.dart';

import '../card_screen.dart';
import 'checkout_screeen.dart';
import 'login_screen.dart';

class BurgerDialogScreen extends StatefulWidget {
  const BurgerDialogScreen({super.key});

  @override
  State<BurgerDialogScreen> createState() => _BurgerDialogScreenState();
}

class _BurgerDialogScreenState extends State<BurgerDialogScreen> {
  final List<String> categories = [
    "Beverages",
    "Burger",
    "Chinese",
    "Combo",
    "Dal",
    "Mocktail",
    "Momos",
    "Pizza",
    "Raita",
    "Rice",
  ];
  final Map<String, List<Map<String, dynamic>>> products = {
    "Beverages": [
      {
        "name": "Cold Drink",
        "price": 120,
        "image": "assets/image/row-of-cocktails.png",
      },
    ],
    "Burger": [
      {
        "name": "Big Tasty",
        "price": 70,
        "image": "assets/image/row-of-cocktails.png",
      },
    ],
    "Pizza": [
      {"name": "Cheese Pizza", "price": 180, "image": "assets/image/pizza.jpg"},
    ],
    "Chinese": [
      {"name": "Chowmein", "price": 120, "image": "assets/image/chowmein.png"},
      {
        "name": "Spring Roll",
        "price": 90,
        "image": "assets/image/chowmein.png",
      },
    ],
    "Combo": [
      {
        "name": "Burger + Fries",
        "price": 220,
        "image": "assets/image/Rajma-Chawal.png",
      },
    ],
    "Dal": [
      {"name": "Dal Makhani", "price": 140, "image": "assets/image/Dal.jpg"},
    ],
    "Mocktail": [
      {
        "name": "Virgin Mojito",
        "price": 130,
        "image": "assets/image/row-of-cocktails.png",
      },
    ],
    "Momos": [
      {
        "name": "Veg Momos",
        "price": 90,
        "image": "assets/image/chicken-momo.jpeg",
      },
      {
        "name": "Paneer Momos",
        "price": 120,
        "image": "assets/image/chicken-momo.jpeg",
      },
    ],
    "Raita": [
      {
        "name": "Boondi Raita",
        "price": 60,
        "image": "assets/image/Cucumber-Raita-1.jpg",
      },
    ],
    "Rice": [
      {
        "name": "Fried Rice",
        "price": 150,
        "image": "assets/image/basmati-rice-recipe.jpg",
      },
    ],
  };
  final Map<String, int> cart = {};
  String selectedCategory = "Burger";
  int selectedIndex = 0;
  String searchQuery = "";
  int quantity = 1;
  String selectedSize = "Small (7 inches)";
  final List<Map<String, dynamic>> sizes = [
    {"label": "Small (7 inches)", "price": 80},
    {"label": "Medium (10 inches)", "price": 120},
  ];
  final List<Map<String, dynamic>> extras = [
    {"label": "Cheese Blast", "price": 80},
    {"label": "Extra Cheese", "price": 120},
    {"label": "Paneer Topping", "price": 120},
  ];
  final Set<String> selectedExtras = {};

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    bool isTablet = size.width > 600;
    String currentCategory = categories[selectedIndex];
    List<Map<String, dynamic>> categoryProducts =
        (products[currentCategory] ?? []).where((product) {
          final name = product["name"].toString().toLowerCase();
          return name.contains(searchQuery);
        }).toList();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Maharaja Restaurant",
          style: TextStyle(color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF042187), Color(0xFF042084), Color(0xFF031C74)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          const CircleAvatar(
            backgroundImage: AssetImage("assets/image/person.png"),
          ),
          const SizedBox(width: 10),
          const Center(
            child: Text("User Name", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 107,
            height: 40,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        title: const Text("Logout"),
                        content: const Text("Are you sure you want to logout?"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(ctx).pop();
                            },
                            child: const Text("Cancel", style: TextStyle(color: Colors.black),),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF042084),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => LoginScreen(),));

                            },
                            child: const Text(
                              "Yes, Logout",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Find the Items...",
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFE0E0E0),
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFF17541),
                    width: 1.5,
                  ),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase();
                });
              },
            ),
          ),

          Expanded(
            child: Row(
              children: [
                Container(
                  width: isTablet ? 200 : 120,
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF2F1F1),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12),
                            topRight: Radius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Food",
                          style: TextStyle(
                            fontSize: isTablet ? 20 : 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          itemCount: categories.length,
                          padding: const EdgeInsets.all(12),
                          itemBuilder: (context, index) {
                            final isSelected = selectedIndex == index;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(vertical: 6),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: isTablet ? 14 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                      isSelected
                                          ? Color(0xFFF17541)
                                          : Colors.transparent,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  categories[index],
                                  style: TextStyle(
                                    fontSize: isTablet ? 18 : 14,
                                    color:
                                        isSelected
                                            ? Colors.white
                                            : Colors.black,
                                    fontWeight:
                                        isSelected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child:
                      categoryProducts.isEmpty
                          ? const Center(
                            child: Text(
                              "No items in this category",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                          )
                          : GridView.builder(
                            padding: const EdgeInsets.all(12),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: isTablet ? 2 : 1,
                                  crossAxisSpacing: 10,
                                  mainAxisSpacing: 10,
                                  childAspectRatio: isTablet ? 0.8 : 0.9,
                                ),
                            itemCount: categoryProducts.length,
                            itemBuilder: (context, index) {
                              final product = categoryProducts[index];
                              final productName = product["name"];
                              final price = product["price"];
                              final image = product["image"];


                              return SizedBox(
                                width: 140,
                                height: 200,
                                child: Card(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                    side: const BorderSide(
                                      color: Color(0xFFCCCCCC),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(12),
                                            ),
                                        child: Image.asset(
                                          image,
                                          width: double.infinity,
                                          height: isTablet ? 120 : 135,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 10),
                                          Center(
                                            child: Text(
                                              productName,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: isTablet ? 14 : 13,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            "₹$price",
                                            style: TextStyle(
                                              fontSize: isTablet ? 13 : 12,
                                              color: Colors.green[700],
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 20),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 0,
                                        ),
                                        child: Center(
                                          child:
                                              (cart[productName] ?? 0) == 0
                                                  ? ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor:
                                                          const Color(
                                                            0xFFF17541,
                                                          ),
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 90,
                                                            vertical: 12,
                                                          ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                      ),
                                                      minimumSize: Size.zero,
                                                      tapTargetSize:
                                                          MaterialTapTargetSize
                                                              .shrinkWrap,
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        cart[productName] = 1;
                                                      });
                                                    },
                                                    child: const Text(
                                                      "Add",
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  )
                                                  : Container(
                                                    width: 195,
                                                    height: 40,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFFFF3EE,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      border: Border.all(
                                                        color: const Color(
                                                          0xFFF17541,
                                                        ),
                                                        width: 1.5,
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        // Minus
                                                        GestureDetector(
                                                          onTap: () {
                                                            setState(() {
                                                              if ((cart[productName] ??
                                                                      0) >
                                                                  1) {
                                                                cart[productName] =
                                                                    cart[productName]! -
                                                                    1;
                                                              } else {
                                                                cart.remove(
                                                                  productName,
                                                                );
                                                              }
                                                            });
                                                          },
                                                          child: const Icon(
                                                            Icons.remove,
                                                            color: Color(
                                                              0xFFF17541,
                                                            ),
                                                            size: 20,
                                                          ),
                                                        ),
                                                        // Quantity
                                                        Text(
                                                          "${cart[productName]}",
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color:
                                                                    Colors
                                                                        .black,
                                                              ),
                                                        ),
                                                        // Plus
                                                        GestureDetector(
                                                          onTap: () {
                                                            setState(() {
                                                              cart[productName] =
                                                                  (cart[productName] ??
                                                                      0) +
                                                                  1;
                                                            });
                                                          },
                                                          child: const Icon(
                                                            Icons.add,
                                                            color: Color(
                                                              0xFFF17541,
                                                            ),
                                                            size: 20,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar:
          categories.isNotEmpty
              ? SafeArea(
                child: Container(
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${categories.length} item added",
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF17541),
                          side: const BorderSide(
                            color: Color(0xFFF17541),
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          _showProductDialog(context);
                        },
                        child: const Text(
                          "Checkout",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : const SizedBox.shrink(),
    );
  }
  void _showProductDialog(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 600;
    showDialog(
      context: context,
      builder: (context) {
        int quantity = 1;

        return StatefulBuilder(
          builder: (context, setState) {
            return  SingleChildScrollView(
              child:
              Padding(
                padding: const EdgeInsets.only(top: 70),
                child: Dialog(backgroundColor: Color(0xFFF0F0F0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  insetPadding: EdgeInsets.symmetric(
                    horizontal: isTablet ? size.width * 0.2 : 16,
                    vertical: isTablet ? 40 : 16,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title Row
                      Transform.translate(offset: Offset(0, -20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Type of Burgers",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.close, color: Colors.black),
                                onPressed: () => Navigator.pop(context),
                              ),
                            ],
                          ),
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          "assets/image/burger.png",
                          height: isTablet ? 220 : 180,
                          width: double.infinity,

                        ),
                      ),

                      const SizedBox(height: 12),
                      Card(
                        color: Colors.white,
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sectionTitle("Size", "Required Select any 1 option"),
                            const Divider(height: 1),
                            ...sizes.map((item) {
                              final isSelected = selectedSize == item['label'];
                              return InkWell(
                                onTap: () {
                                  setState(() => selectedSize = item['label']);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [

                                      Row(
                                        children: [
                                          Icon(
                                            isSelected
                                                ? Icons.check_box
                                                : Icons.check_box_outline_blank,
                                            color: isSelected ? const Color(0xFFF17541) : Colors.grey,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            item['label'],
                                            style: TextStyle(
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        "₹${item['price']}",
                                        style: TextStyle(
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                      ),
                      Card(
                        color: Colors.white,
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sectionTitle("Extra", "Select Up to 3 options"),
                            const Divider(height: 1),
                            ...extras.map((item) {
                              final isSelected = selectedExtras.contains(item['label']);
                              return InkWell(
                                onTap: () {
                                  setState(() {
                                    if (isSelected) {
                                      selectedExtras.remove(item['label']);
                                    } else if (selectedExtras.length < 3) {
                                      selectedExtras.add(item['label']);
                                    }
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            isSelected
                                                ? Icons.check_box
                                                : Icons.check_box_outline_blank,
                                            color: isSelected ? const Color(0xFFF17541) : Colors.grey,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            item['label'],
                                            style: TextStyle(
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),

                                      Text(
                                        "₹${item['price']}",
                                        style: TextStyle(
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, -2),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 90),
                              child: Container(
                                height: 45,
                                decoration: BoxDecoration(
                                    border: Border.all(color: const Color(0xFFF17541)),
                                    borderRadius: BorderRadius.circular(8),
                                    color: Color(0xFFFFECE4)
                                ),
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove, color: Color(0xFFF17541)),
                                      onPressed: () {
                                        setState(() {
                                          if (quantity > 1) quantity--;
                                        });
                                      },
                                    ),
                                    Text(
                                      "$quantity",
                                      style: const TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.add, color: Color(0xFFF17541)),
                                      onPressed: () {
                                        setState(() {
                                          quantity++;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),

                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF17541),
                                  padding: const EdgeInsets.symmetric(vertical: 15,),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () {
                                  int basePrice = sizes
                                      .firstWhere((e) => e['label'] == selectedSize)['price'];
                                  int extrasPrice = selectedExtras.fold(
                                      0,
                                          (sum, label) =>
                                      sum +
                                          (extras.firstWhere((e) => e['label'] == label)
                                          ['price'] as int));
                                  int total = (basePrice + extrasPrice) * quantity;

                                  print(
                                      "Added $selectedSize + $selectedExtras → ₹$total");
                                  Navigator.pop(context);
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) => OrderScreen(),));
                                },
                                child: Text(
                                  "Add item ₹200",
                                  style: const TextStyle(
                                      color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget sectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(subtitle, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
