import 'package:flutter/material.dart';
import 'package:kiosk_app_ui/screen/checkout_screeen.dart';
import 'package:kiosk_app_ui/screen/home.dart';
import 'package:kiosk_app_ui/screen/order_summary_screen.dart';
import 'package:kiosk_app_ui/screen/splash_screen.dart';

//
// import 'checkout_screeen.dart';
//
// class RestaurantHome2 extends StatefulWidget {
//   const RestaurantHome2({super.key});
//
//   @override
//   State<RestaurantHome2> createState() => _RestaurantHome2State();
// }
//
// class _RestaurantHome2State extends State<RestaurantHome2> {
//   String searchQuery = "";
//   String selectedCategory = "Burger";
//   final List<String> categories = [
//     "Food",
//     "Beverages",
//     "Burger",
//     "Chinese",
//     "Combo",
//     "Dal",
//     "Mocktail",
//     "Momos",
//     "Pizza",
//     "Raita",
//     "Rice",
//   ];
//   final Map<String, List<Map<String, dynamic>>> products = {
//     "Food": [
//       {
//         "name": "Special Thali",
//         "price": 250,
//         "image": "assets/image/Agua Frescas - Nutrition to Fit by….jpg",
//       },
//       {
//         "name": "Paneer Tikka",
//         "price": 180,
//         "image": "assets/image/Agua Frescas - Nutrition to Fit by….jpg",
//       },
//     ],
//     "Beverages": [
//       {"name": "Agua Frescas", "price": 90, "image": "assets/image/Combo.jpg"},
//       {"name": "Cold Drink", "price": 120, "image": "assets/image/Combo.jpg"},
//     ],
//     "Burger": [
//       {"name": "Big Mac", "price": 45, "image": "assets/image/download.jpg"},
//       {
//         "name": "Cheese Burger",
//         "price": 100,
//         "image": "assets/image/download.jpg",
//       },
//       {"name": "Big Tasty", "price": 70, "image": "assets/image/download.jpg"},
//     ],
//     "Pizza": [
//       {"name": "Veggie Pizza", "price": 150, "image": "assets/image/pizza.jpg"},
//       {"name": "Cheese Pizza", "price": 180, "image": "assets/image/pizza.jpg"},
//     ],
//     "Chinese": [
//       {"name": "Chowmein", "price": 120, "image": "assets/image/chowmein.png"},
//       {
//         "name": "Spring Roll",
//         "price": 90,
//         "image": "assets/image/chowmein.png",
//       },
//     ],
//     "Combo": [
//       {
//         "name": "Burger + Fries",
//         "price": 220,
//         "image": "assets/image/Rajma-Chawal.png",
//       },
//     ],
//     "Dal": [
//       {"name": "Dal Makhani", "price": 140, "image": "assets/image/Dal.jpg"},
//     ],
//     "Mocktail": [
//       {
//         "name": "Virgin Mojito",
//         "price": 130,
//         "image": "assets/image/row-of-cocktails.png",
//       },
//     ],
//     "Momos": [
//       {
//         "name": "Veg Momos",
//         "price": 90,
//         "image": "assets/image/chicken-momo.jpeg",
//       },
//       {
//         "name": "Paneer Momos",
//         "price": 120,
//         "image": "assets/image/chicken-momo.jpeg",
//       },
//     ],
//     "Raita": [
//       {
//         "name": "Boondi Raita",
//         "price": 60,
//         "image": "assets/image/Cucumber-Raita-1.jpg",
//       },
//     ],
//     "Rice": [
//       {
//         "name": "Fried Rice",
//         "price": 150,
//         "image": "assets/image/basmati-rice-recipe.jpg",
//       },
//       {
//         "name": "Jeera Rice",
//         "price": 120,
//         "image": "assets/image/basmati-rice-recipe.jpg",
//       },
//     ],
//   };
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final isTablet = size.width >= 800;
//
//     return Scaffold(
//       appBar: AppBar(automaticallyImplyLeading: false,
//         title: const Text(
//           "Maharaja Restaurant",
//           style: TextStyle(color: Colors.white),
//         ),
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color(0xFF042187),
//                 Color(0xFF042084),
//                 Color(0xFF031C74),
//                 Color(0xFF010821),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//         actions: [
//           const CircleAvatar(
//             backgroundImage: AssetImage("assets/image/person.png"),
//           ),
//           const SizedBox(width: 10),
//           const Center(
//             child: Text("User Name", style: TextStyle(color: Colors.white)),
//           ),
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 107,
//             height: 40,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.white),
//               ),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Text(
//                   "Logout",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//         ],
//       ),
//       body:
//           isTablet
//               ? Column(
//                 children: [
//                   Container(
//                     width: 220,
//                     color: Colors.grey.shade100,
//                     child: CategoryList(
//                       categories: categories,
//                       selected: selectedCategory,
//                       onTap: (cat) {
//                         setState(() {
//                           selectedCategory = cat;
//                         });
//                       },
//                     ),
//                   ),
//                   // RIGHT SIDE PRODUCTS
//                   Expanded(
//                     child: ProductGrid(
//                       isTablet: true,
//                       items: products[selectedCategory] ?? [],
//                     ),
//                   ),
//                 ],
//               )
//               : Column(
//                 children: [
//                   Container(
//                     height: 90,
//                     color: Colors.grey.shade100,
//                     child: CategoryList(
//                       categories: categories,
//                       horizontal: true,
//                       selected: selectedCategory,
//                       onTap: (cat) {
//                         setState(() {
//                           selectedCategory = cat;
//                         });
//                       },
//                     ),
//                   ),
//                   Expanded(
//                     child: Column(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               border: Border.all(color: Colors.grey.shade300),
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: TextField(
//                               decoration: InputDecoration(
//                                 hintText: "Search Your Food",
//                                 prefixIcon: const Icon(Icons.search),
//                                 filled: true,
//                                 fillColor: Colors.white,
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   vertical: 0,
//                                   horizontal: 12,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                   borderSide: BorderSide.none,
//                                 ),
//                               ),
//                               onChanged: (value) {
//                                 setState(() {
//                                   searchQuery = value.toLowerCase();
//                                 });
//                               },
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: Builder(
//                             builder: (context) {
//                               final items =
//                                   products[selectedCategory]!
//                                       .where(
//                                         (item) => item["name"]
//                                             .toLowerCase()
//                                             .contains(searchQuery),
//                                       )
//                                       .toList();
//
//                               return items.isEmpty
//                                   ? const Center(
//                                     child: Text(
//                                       "No Food Found",
//                                       style: TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   )
//                                   : GridView.builder(
//                                     padding: const EdgeInsets.all(12),
//                                     gridDelegate:
//                                         SliverGridDelegateWithFixedCrossAxisCount(
//                                           crossAxisCount: isTablet ? 4 : 2,
//                                           crossAxisSpacing: 12,
//                                           mainAxisSpacing: 12,
//                                           childAspectRatio: 0.9,
//                                         ),
//                                     itemCount: items.length,
//                                     itemBuilder: (context, index) {
//                                       final item = items[index];
//                                       return InkWell(
//                                         onTap:
//                                             () => _showProductDialog(
//                                               context,
//                                               item,
//                                             ),
//                                         child: ProductCard(
//                                           name: item["name"],
//                                           price: item["price"],
//                                           image: item["image"],
//                                         ),
//                                       );
//                                     },
//                                   );
//                             },
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//       bottomNavigationBar:
//           categories.isNotEmpty
//               ? SafeArea(
//                 child: Container(
//                   margin: const EdgeInsets.all(12),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 12,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.1),
//                         blurRadius: 10,
//                         offset: const Offset(0, -2),
//                       ),
//                     ],
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "${categories.length} item added",
//                         style: const TextStyle(
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                       ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Color(0xFFF17541),
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 12,
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => CheckoutScreen(),
//                             ),
//                           );
//                         },
//                         child: const Text(
//                           "Checkout",
//                           style: TextStyle(fontSize: 16),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//               : const SizedBox.shrink(),
//     );
//   }
//
//   void _showProductDialog(BuildContext context, Map<String, dynamic> item) {
//     showDialog(
//       context: context,
//       builder: (context) {
//         int quantity = 1;
//         int selectedIndex = 0;
//         final sizes = [
//           {"name": "Small (7 inches)", "price": 80},
//           {"name": "Medium (10 inches)", "price": 120},
//         ];
//
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return Dialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           "Type of Burgers",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         IconButton(
//                           icon: const Icon(Icons.close),
//                           onPressed: () => Navigator.pop(context),
//                         ),
//                       ],
//                     ),
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.asset(
//                         "assets/image/Frame 1000005982.png",
//                         height: 150,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     const Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         "Size (Select 1 option)",
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Column(
//                       children: List.generate(sizes.length, (index) {
//                         return ListTile(
//                           title: Text(
//                             "${sizes[index]["name"]}   ₹${sizes[index]["price"]}",
//                           ),
//                           leading: Radio<int>(
//                             activeColor: Color(0xFFF17541),
//                             value: index,
//                             groupValue: selectedIndex,
//                             onChanged: (value) {
//                               setState(() => selectedIndex = value!);
//                             },
//                           ),
//                         );
//                       }),
//                     ),
//                     const SizedBox(height: 12),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             IconButton(
//                               onPressed: () {
//                                 if (quantity > 1) {
//                                   setState(() => quantity--);
//                                 }
//                               },
//                               icon: const Icon(Icons.remove),
//                             ),
//                             Text(
//                               "$quantity",
//                               style: const TextStyle(fontSize: 16),
//                             ),
//                             IconButton(
//                               onPressed: () => setState(() => quantity++),
//                               icon: const Icon(Icons.add),
//                             ),
//                           ],
//                         ),
//                         ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Color(0xFFF17541),
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 20,
//                               vertical: 12,
//                             ),
//                           ),
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => CheckoutScreen(),
//                               ),
//                             );
//                             // Navigator.pop(context);
//                           },
//                           child: const Text(
//                             "Add Item ",
//                             style: TextStyle(fontSize: 16),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
// class CategoryList extends StatelessWidget {
//   final List<String> categories;
//   final String selected;
//   final Function(String) onTap;
//   final bool horizontal;
//
//   const CategoryList({
//     super.key,
//     required this.categories,
//     required this.selected,
//     required this.onTap,
//     this.horizontal = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       scrollDirection: horizontal ? Axis.horizontal : Axis.vertical,
//       itemCount: categories.length,
//       itemBuilder: (context, index) {
//         final cat = categories[index];
//         final isSelected = cat == selected;
//
//         return GestureDetector(
//           onTap: () => onTap(cat),
//           child: Container(
//             margin:
//                 horizontal
//                     ? const EdgeInsets.symmetric(horizontal: 8, vertical: 20)
//                     : const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             decoration: BoxDecoration(
//               color: isSelected ? Colors.orange : Colors.white,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(
//                 color: isSelected ? Colors.orange : Colors.grey.shade300,
//               ),
//             ),
//             child: Text(
//               cat,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: isSelected ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
//
// class ProductGrid extends StatelessWidget {
//   final bool isTablet;
//   final List<Map<String, dynamic>> items;
//
//   const ProductGrid({super.key, required this.isTablet, required this.items});
//
//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       padding: const EdgeInsets.all(16),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: isTablet ? 3 : 2,
//         childAspectRatio: 3 / 4,
//         crossAxisSpacing: 16,
//         mainAxisSpacing: 16,
//       ),
//       itemCount: items.length,
//       itemBuilder: (context, index) {
//         final item = items[index];
//         return ProductCard(
//           name: item["name"],
//           image: item["image"],
//           price: item["price"],
//         );
//       },
//     );
//   }
// }
//
// class ProductCard extends StatefulWidget {
//   final String name;
//   final String image;
//   final int price;
//
//   const ProductCard({
//     super.key,
//     required this.name,
//     required this.image,
//     required this.price,
//   });
//
//   @override
//   State<ProductCard> createState() => _ProductCardState();
// }
//
// class _ProductCardState extends State<ProductCard> {
//   int quantity = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(widget.image, height: 80),
//           const SizedBox(height: 10),
//           Text(
//             widget.name,
//             style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//           ),
//           Text("₹ ${widget.price}"),
//           const SizedBox(height: 10),
//
//           quantity == 0
//               ?
//           ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFFF17541),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   minimumSize: const Size(155, 40),
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     quantity = 1;
//                   });
//                 },
//                 child: const Text("Add", style: TextStyle(color: Colors.white)),
//               )
//               : Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 margin: const EdgeInsets.symmetric(horizontal: 16),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFF0E9),
//                   border: Border.all(color: const Color(0xFFF17541)),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     IconButton(
//                       icon: const Icon(Icons.remove, color: Color(0xFFF17541)),
//                       onPressed: () {
//                         setState(() {
//                           if (quantity > 1) {
//                             quantity--;
//                           } else {
//                             quantity = 0;
//                           }
//                         });
//                       },
//                     ),
//                     Text(
//                       quantity.toString(),
//                       style: const TextStyle(fontSize: 16),
//                     ),
//                     IconButton(
//                       icon: const Icon(Icons.add, color: Color(0xFFF17541)),
//                       onPressed: () {
//                         setState(() {
//                           quantity++;
//                         });
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//         ],
//       ),
//     );
//   }
// }

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kiosk App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}



class ProductDialogUI extends StatefulWidget {
  const ProductDialogUI({super.key});

  @override
  State<ProductDialogUI> createState() => _ProductDialogUIState();
}

class _ProductDialogUIState extends State<ProductDialogUI> {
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
    final bool isTablet = size.width > 600;

    return SingleChildScrollView(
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

              // Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  "assets/image/burger.png",
                  height: isTablet ? 220 : 180,
                  width: double.infinity,

                ),
              ),

              const SizedBox(height: 12),
              Card(color: Color(0xFFFFFFFF),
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
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item['label'],
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color:   Colors.black,
                                ),
                              ),
                              Text(
                                "₹${item['price']}",
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color:   Colors.black,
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

              Card(color: Color(0xFFFFFFFF),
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
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFFFFF3ED) : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item['label'],
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? const Color(0xFFF17541) : Colors.black,
                                ),
                              ),
                              Text(
                                "₹${item['price']}",
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? const Color(0xFFF17541) : Colors.black,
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
                          padding: const EdgeInsets.symmetric(vertical: 14,),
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



















// class BurgerDialog extends StatefulWidget {
//   const BurgerDialog({super.key});
//
//   @override
//   State<BurgerDialog> createState() => _BurgerDialogState();
// }
//
// class _BurgerDialogState extends State<BurgerDialog> {
//   int selectedIndex = 0;
//   int quantity = 1;
//   TextEditingController requestController = TextEditingController();
//
//   final List<Map<String, dynamic>> burgers = [
//     {
//       "name": "Double Cheese",
//       "price": 45,
//       "image": "assets/image/Frame 1000005982.png",
//     },
//     {
//       "name": "Cheese Burger",
//       "price": 80,
//       "image": "assets/image/Frame 1000005982.png",
//     },
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final bool isTablet = size.width > 600;
//
//     return Dialog(
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Container(
//         width: isTablet ? 500 : double.infinity,
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Type of Burgers",
//                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.close),
//                   onPressed: () => Navigator.pop(context),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Row(
//               children: List.generate(burgers.length, (index) {
//                 final burger = burgers[index];
//                 final bool isSelected = selectedIndex == index;
//                 return Expanded(
//                   child: GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         selectedIndex = index;
//                       });
//                     },
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 8),
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         border: Border.all(
//                           color:
//                               isSelected
//                                   ? Color(0xFFF17541)
//                                   : Colors.grey.shade300,
//                           width: 1.0,
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                         color: Colors.white,
//                       ),
//                       child: Column(
//                         children: [
//                           Image.asset(burger["image"], height: 70),
//                           const SizedBox(height: 8),
//                           Text(
//                             burger["name"],
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 14,
//                             ),
//                           ),
//                           Text(
//                             "₹${burger["price"]}",
//                             style: const TextStyle(
//                               color: Colors.black54,
//                               fontSize: 12,
//                             ),
//                           ),
//                           if (isSelected)
//                             const Icon(
//                               Icons.check_circle,
//                               color: Color(0xFFF17541),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//             ),
//             const SizedBox(height: 20),
//
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 "Add a cooking request (optional)",
//                 style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
//               ),
//             ),
//             const SizedBox(height: 6),
//             TextField(
//               controller: requestController,
//               maxLines: 2,
//               style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//               decoration: InputDecoration(
//                 filled: true,
//                 fillColor: Colors.grey.shade100,
//                 hintText: "e.g Don't make it too spicy",
//                 hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
//                 enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: BorderSide(color: Color(0xFFF3F2F2), width: 1.0),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(5),
//                   borderSide: const BorderSide(
//                     color: Color(0xFFF17541),
//                     width: 1.0,
//                   ),
//                 ),
//                 contentPadding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 14,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Container(
//                   height: 42,
//                   decoration: BoxDecoration(
//                     color: Color(0xFFFFECE4),
//                     borderRadius: BorderRadius.circular(8),
//                     border: Border.all(color: Color(0xFFF17541), width: 1.0),
//                   ),
//                   child: Row(
//                     children: [
//                       IconButton(
//                         onPressed: () {
//                           setState(() {
//                             if (quantity > 1) quantity--;
//                           });
//                         },
//                         icon: const Icon(Icons.remove, color: Color(0xFFB25730)),
//                       ),
//                       Text(
//                         "$quantity",
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                       IconButton(
//                         onPressed: () {
//                           setState(() {
//                             quantity++;
//                           });
//                         },
//                         icon: const Icon(Icons.add, color: Color(0xFFB25730)),
//                       ),
//                     ],
//                   ),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xFFF17541),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 24,
//                       vertical: 12,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: () {
//                     final total = burgers[selectedIndex]["price"] * quantity;
//                     print(
//                       "Added ${burgers[selectedIndex]["name"]} x $quantity = ₹$total",
//                     );
//                     Navigator.pop(context);
//                   },
//                   child: Text(
//                     "Add item ₹${burgers[selectedIndex]["price"] * quantity}",
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }






// class OrderScreen3 extends StatelessWidget {
//   const OrderScreen3({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final bool isTablet = size.width > 800;
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         title: const Text(
//           "Maharaja Restaurant",
//           style: TextStyle(color: Colors.white),
//         ),
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color(0xFF042187),
//                 Color(0xFF042084),
//                 Color(0xFF031C74),
//
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//         actions: [
//           const CircleAvatar(
//             backgroundImage: AssetImage("assets/image/person.png"),
//           ),
//           const SizedBox(width: 10),
//           const Center(
//             child: Text("User Name", style: TextStyle(color: Colors.white)),
//           ),
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 107,
//             height: 40,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.white),
//               ),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Text(
//                   "Logout",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(isTablet ? 24 : 12),
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   IconButton(
//                     onPressed: () {},
//                     icon: const Icon(Icons.arrow_back, color: Colors.black),
//                   ),
//                   const SizedBox(width: 8),
//                   const Text(
//                     "Table 1 (Items-2)",
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
//                   ),
//                   const Spacer(),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.red[400],
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: const Text(
//                       "14:28:07",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               buildOrderTile("E0025", 210.00, isTablet),
//
//               Transform.translate(
//                 offset: Offset(0, -120),
//                 child: Expanded(
//                   child: Card(
//                     margin: EdgeInsets.symmetric(vertical: 125),
//                     color: Colors.white,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                       side: const BorderSide(
//                         color: Color(0xFFCCCCCC),
//                         width: 1.0,
//                       ),
//                     ),
//                     elevation: 0,
//                     child: Padding(
//                       padding: EdgeInsets.all(isTablet ? 16 : 12),
//                       child: Column(
//                         children: [
//                           buildCartRow(isTablet, "Magic Cheese", 100),
//                           const Divider(thickness: 1),
//                           buildCartRow(isTablet, "Cheese Burger", 200),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Transform.translate(
//                 offset: Offset(0, -230),
//                 child: Container(
//                   padding: EdgeInsets.all(isTablet ? 24 : 16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(
//                       color: Color(0xFFCCCCCC),
//                       width: 1.0,
//                     ), // border
//                   ),
//                   child: Column(
//                     children: [
//                       buildSummaryRow("Sub Total", 300),
//                       buildSummaryRow("Tax", 0),
//                       const Divider(thickness: 1.2),
//                       buildSummaryRow("Total", 300, isBold: true),
//                       const SizedBox(height: 16),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           OutlinedButton(
//                             onPressed: () {},
//                             style: OutlinedButton.styleFrom(
//                               side: const BorderSide(
//                                 color: Color(0xFFCCCCCC),
//                                 width: 1.0,
//                               ),
//                               // border color
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 24,
//                                 vertical: 12,
//                               ),
//                             ),
//                             child: const Text(
//                               "Cancel",
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ),
//
//                           const SizedBox(width: 16),
//                           ElevatedButton(
//                             onPressed: () {},
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFFF17541),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 24,
//                                 vertical: 12,
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             child: const Text(
//                               "Print KOT",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Transform.translate(
//                 offset: Offset(0, -85),
//                 child: Container(
//                   color: Colors.white,
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(12),
//                     onTap: () {
//                       // button action
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         vertical: 16,
//                         horizontal: 24,
//                       ),
//                       child: Center(
//                         child: InkWell(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => OrderScreen2(),
//                               ),
//                             );
//                           },
//                           child: Text(
//                             "Add more items",
//                             style: const TextStyle(
//                               fontSize: 16,
//                               color: Color(0xFF042085),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   Widget buildCartRow(bool isTablet, String name, int price) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               border: Border.all(color: Color(0xFFE0E0E0), width: 2),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: Image.asset(
//                 "assets/image/Frame 1000005982.png",
//                 height: isTablet ? 80 : 50,
//                 width: isTablet ? 80 : 50,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name,
//                   style: TextStyle(
//                     fontSize: isTablet ? 18 : 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   "₹$price",
//                   style: TextStyle(
//                     fontSize: isTablet ? 16 : 14,
//                     color: Colors.grey[700],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             decoration: BoxDecoration(
//               border: Border.all(color: Color(0xFFD8967C)),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Row(
//               children: [
//                 IconButton(
//                   onPressed: () {},
//                   icon: const Icon(
//                     Icons.remove,
//                     color: Colors.redAccent,
//                     size: 20,
//                   ),
//                 ),
//                 const Text("1", style: TextStyle(fontWeight: FontWeight.bold)),
//                 IconButton(
//                   onPressed: () {},
//                   icon: const Icon(Icons.add, color: Colors.red, size: 20),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 8),
//           IconButton(
//             onPressed: () {},
//             icon: Image.asset("assets/image/Vector.png", height: 20),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildSummaryRow(String title, double amount, {bool isBold = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//               fontSize: isBold ? 16 : 14,
//             ),
//           ),
//           const Spacer(),
//           Text(
//             "₹${amount.toStringAsFixed(2)}",
//             style: TextStyle(
//               fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//               fontSize: isBold ? 16 : 14,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildOrderTile(String orderId, double amount, bool isTablet) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
//       color: Colors.white,
//       shape: RoundedRectangleBorder(
//         side: const BorderSide(color: Color(0xFFD9D9D9), width: 1.1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: ExpansionTile(
//         tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//         childrenPadding: const EdgeInsets.symmetric(
//           horizontal: 16,
//           vertical: 10,
//         ),
//         title: Row(
//           children: [
//             Text(
//               "Order - $orderId",
//               style: TextStyle(
//                 color: Color(0xFF042084),
//                 fontSize: isTablet ? 18 : 15,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             Text(
//               "    Amt - ₹${amount.toStringAsFixed(2)}",
//               style: TextStyle(
//                 color: Color(0xFF042084),
//                 fontSize: isTablet ? 18 : 15,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//         children: const [
//           Text(
//             "Order details will appear here...",
//             style: TextStyle(color: Colors.black54),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class OrderScreen extends StatelessWidget {
//   const OrderScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final bool isTablet = size.width > 600;
//
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         title: const Text(
//           "Maharaja Restaurant",
//           style: TextStyle(color: Colors.white),
//         ),
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 Color(0xFF042187),
//                 Color(0xFF042084),
//                 Color(0xFF031C74),
//                 Color(0xFF010821),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//         actions: [
//           const CircleAvatar(
//             backgroundImage: AssetImage("assets/image/person.png"),
//           ),
//           const SizedBox(width: 10),
//           const Center(
//             child: Text("User Name", style: TextStyle(color: Colors.white)),
//           ),
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 107,
//             height: 40,
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.white),
//               ),
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.transparent,
//                   shadowColor: Colors.transparent,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Text(
//                   "Logout",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Table Info
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "Table 2 (Items-15)",
//                   style: TextStyle(
//                     fontSize: isTablet ? 20 : 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 Text(
//                   "14:28:07",
//                   style: TextStyle(
//                     fontSize: isTablet ? 18 : 14,
//                     color: Colors.red,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Expanded(
//               child:
//                   isTablet
//                       ? GridView.count(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 16,
//                         mainAxisSpacing: 16,
//                         children: [
//                           buildOrderTile("  E0002", 195.00, isTablet),
//                           buildOrderTile("  E0023", 530.00, isTablet),
//                           buildOrderTile("  E0025", 210.00, isTablet),
//                           const SizedBox(height: 16),
//                         ],
//                       )
//                       : ListView(
//                         children: [
//                           buildOrderTile("E0002",   195.00, isTablet),
//                           buildOrderTile("E0023",   530.00, isTablet),
//                           buildOrderTile("E0025",   210.00, isTablet),
//                         ],
//                       ),
//             ),
//
//             const SizedBox(height: 16),
//             Transform.translate(
//               offset: Offset(0, -210),
//               child: Container(
//                 padding: EdgeInsets.all(isTablet ? 24 : 16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(
//                     color: Color(0xFFD9D9D9),
//                     width: 2.0,
//                   ), // border
//                 ),
//                 child: Column(
//                   children: [
//                     buildSummaryRow("Sub Total", 300),
//                     buildSummaryRow("Tax", 0),
//                     const Divider(thickness: 1.2),
//                     buildSummaryRow("Total", 300, isBold: true),
//                     const SizedBox(height: 16),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         OutlinedButton(
//                           onPressed: () {},
//                           style: OutlinedButton.styleFrom(
//                             side: const BorderSide(
//                               color: Color(0xFFCCCCCC),
//                               width: 1.0,
//                             ),
//                             // border color
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 24,
//                               vertical: 12,
//                             ),
//                           ),
//                           child: const Text(
//                             "Cancel",
//                             style: TextStyle(
//                               color: Colors.black,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(width: 16),
//                         ElevatedButton(
//                           onPressed: () {},
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFFF17541),
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 24,
//                               vertical: 12,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                           child: const Text(
//                             "Print KOT",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             Transform.translate(offset: Offset(0, -30),
//               child: Container(color: Colors.white,
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(12),
//                   onTap: () {
//                     // button action
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(
//                       vertical: 16,
//                       horizontal: 24,
//                     ),
//                     child: Center(
//                       child: Text(
//                         "Add more items",
//                         style: const TextStyle(
//                           fontSize: 16,
//                           color: Color(0xFF042085),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildOrderTile(String orderId, double amount, bool isTablet) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
//       color: Colors.white,
//       shape: RoundedRectangleBorder(
//         side: const BorderSide(color: Color(0xFFD9D9D9), width: 1.1),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: ExpansionTile(
//         tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//         childrenPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//         title: Row(
//           children: [
//             Text(
//               "Order - $orderId",
//               style: TextStyle( color: Color(0xFF042084),
//                 fontSize: isTablet ? 18 : 15,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             Text(
//               "    Amt - ₹${amount.toStringAsFixed(2)}",
//               style: TextStyle(color: Color(0xFF042084),
//                 fontSize: isTablet ? 18 : 15,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//         children: const [
//           Text(
//             "Order details will appear here...",
//             style: TextStyle(color: Colors.black54),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget rowText(
//     String left,
//     String right,
//     bool isTablet, {
//     bool isBold = false,
//   }) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           left,
//           style: TextStyle(
//             fontSize: isTablet ? 18 : 15,
//             fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//         Text(
//           right,
//           style: TextStyle(
//             fontSize: isTablet ? 18 : 15,
//             fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// Widget buildSummaryRow(String title, double amount, {bool isBold = false}) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 4),
//     child: Row(
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//             fontSize: isBold ? 16 : 14,
//           ),
//         ),
//         const Spacer(),
//         Text(
//           "₹${amount.toStringAsFixed(2)}",
//           style: TextStyle(
//             fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//             fontSize: isBold ? 16 : 14,
//           ),
//         ),
//       ],
//     ),
//   );
// }
