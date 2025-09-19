import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'order_summary_screen.dart';

class OrderScreen3 extends StatefulWidget {
  const OrderScreen3({super.key});

  @override
  State<OrderScreen3> createState() => _OrderScreen3State();
}

class _OrderScreen3State extends State<OrderScreen3> {
  final Map<String, int> quantities = {"Magic Cheese": 1, "Cheese Burger": 1};
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isTablet = size.width > 800;
    return Scaffold(
      backgroundColor: Colors.white,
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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 24 : 12),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Table 1 (Items-2)",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    "   14:28:07",
                    style: TextStyle(
                      fontSize: isTablet ? 18 : 18,
                      color: Color(0xFFA5102B),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              buildOrderTile(context,"E0025", 210.00, isTablet),

              // Transform.translate(
              //   offset: Offset(0, -120),
              //   child: Container(
              //     margin: EdgeInsets.symmetric(vertical: 125),
              //     child: Card(
              //       color: Colors.white,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(16),
              //         side: const BorderSide(
              //           color: Color(0xFFCCCCCC),
              //           width: 1.0,
              //         ),
              //       ),
              //       elevation: 0,
              //       child: Padding(
              //         padding: EdgeInsets.all(isTablet ? 16 : 12),
              //         child: Column(
              //           children: [
              //             buildCartRow(isTablet, "Magic Cheese", 100),
              //             const Divider(thickness: 1),
              //             buildCartRow(isTablet, "Cheese Burger", 200),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              Column(
                children: [
                  buildCartCard(isTablet),
                ],
              ),
              Transform.translate(
                offset: Offset(0, 5),
                child: Container(
                  padding: EdgeInsets.all(isTablet ? 24 : 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Color(0xFFCCCCCC),
                      width: 1.0,
                    ), // border
                  ),
                  child: Column(
                    children: [
                      buildSummaryRow("Sub Total", 300),
                      buildSummaryRow("Tax", 0),
                      const Divider(thickness: 1.2),
                      buildSummaryRow("Total", 300, isBold: true),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: Color(0xFFCCCCCC),
                                width: 1.0,
                              ),
                              // border color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                            ),
                            child: const Text(
                              "Cancel",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),

                          const SizedBox(width: 16),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF17541),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Print KOT",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Transform.translate(
                offset: Offset(0, 130),
                child: Container(
                  color: Colors.grey[100],
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      // button action
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 24,
                      ),
                      child: Center(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => OrderScreen2(),
                              ),
                            );
                          },
                          child: Text(
                            "Add more items",
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF042085),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildCartCard(bool isTablet) {
    return Card(color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFCCCCCC), width: 1.0),
      ),
      elevation: 0,
      child: Padding(
        padding: EdgeInsets.all(isTablet ? 16 : 12),
        child: Column(
          children: [
            buildCartRow(isTablet, "Magic Cheese", 100),
            const Divider(thickness: 1),
            buildCartRow(isTablet, "Cheese Burger", 200),
          ],
        ),
      ),
    );
  }

  Widget buildCartRow(bool isTablet, String name, int price) {
    int quantity = quantities[name] ?? 1;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Color(0xFFE0E0E0), width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/image/Frame 1000005982.png",
                height: isTablet ? 80 : 50,
                width: isTablet ? 80 : 50,

              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: isTablet ? 18 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "₹$price",
                  style: TextStyle(
                    fontSize: isTablet ? 16 : 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFFECE4),
              border: Border.all(color: const Color(0xFFF17541)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (quantity > 1) {
                      setState(() => quantities[name] = quantity - 1);
                    }
                  },
                  icon: const Icon(
                    Icons.remove,
                    color: Colors.redAccent,
                    size: 20,
                  ),
                ),
                Text(
                  "$quantity",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                IconButton(
                  onPressed:
                      () => setState(() => quantities[name] = quantity + 1),
                  icon: const Icon(Icons.add, color: Colors.red, size: 20),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {},
            icon: Image.asset("assets/image/Vector.png", height: 20),
          ),
        ],
      ),
    );
  }

  Widget buildSummaryRow(String title, double amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
            ),
          ),
          const Spacer(),
          Text(
            "₹${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOrderTile(BuildContext context, String orderId, double amount, bool isTablet) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFD9D9D9), width: 1.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child:
      Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          iconColor: const Color(0xFF042084),
          collapsedIconColor: const Color(0xFF042084),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          childrenPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          title: Row(
            children: [
              Text(
                "Order - $orderId",
                style: TextStyle(
                  color: const Color(0xFF042084),
                  fontSize: isTablet ? 18 : 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "    Amt - ₹${amount.toStringAsFixed(2)}",
                style: TextStyle(
                  color: const Color(0xFF042084),
                  fontSize: isTablet ? 18 : 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          children: const [
            Text(
              "Order details will appear here...",
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

}
