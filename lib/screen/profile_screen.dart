import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          Container(
            height: size.height * 0.3,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://i.pinimg.com/1200x/60/d1/b5/60d1b5f891c4862a91b61224d7abba4a.jpg",
                ),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),
                Center(
                  child: const Text(
                    "My Profile",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                Transform.translate(
                  offset: Offset(0, 70),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 25,
                      horizontal: 20,
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 55,
                          backgroundImage: NetworkImage("https://i.pravatar.cc/300?img=2"),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Ayush Sharma",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2C2C54),
                          ),
                        ),
                        Text(
                          "+1 584 567 678",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 50),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _buildOption(
                        Icons.person_outline,
                        "Edit Profile",
                        Colors.black,
                      ),
                      _buildOption(
                        Icons.book_outlined,
                        "Complaints",
                        Colors.black,
                      ),
                      _buildOption(
                        Icons.groups_outlined,
                        "Inventory",
                        Colors.black,
                      ),
                      _buildOption(Icons.help_outline, "Help", Colors.black),
                      _buildOption(Icons.logout, "Log Out", Colors.black),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(IconData icon, String title, Color color) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey.withOpacity(0.15),
        child: Icon(icon, color: color),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      onTap: () {},
    );
  }
}
