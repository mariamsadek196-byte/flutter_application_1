import 'package:flutter/material.dart';

class settingScreen extends StatefulWidget {
  const settingScreen({super.key});

  @override
  State<settingScreen> createState() => _settingScreenState();
}

class _settingScreenState extends State<settingScreen> {
  bool notification = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F4F0),

      appBar: AppBar(
        backgroundColor: Colors.black87,
        centerTitle: true,
        title: const Text("Smart Home NTI"),
        leading: const Icon(Icons.menu),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Profile Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade800,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                CircleAvatar(radius: 30, child: Icon(Icons.person)),

                SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Rebecca Barbara",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "rebecca@smarthome.io",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                Icon(Icons.arrow_forward_ios, color: Colors.white),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "ACCOUNT",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          buildItem(icon: Icons.person_outline, title: "Edit Profile"),

          buildItem(icon: Icons.visibility_outlined, title: "Privacy"),

          buildItem(icon: Icons.security, title: "Security"),

          const SizedBox(height: 25),

          const Text(
            "PREFERENCES",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(15),
            margin: const EdgeInsets.only(bottom: 10),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),

            child: Row(
              children: [
                const Icon(Icons.notifications),

                const SizedBox(width: 15),

                const Expanded(
                  child: Text("Notifications", style: TextStyle(fontSize: 18)),
                ),

                Switch(
                  value: notification,
                  onChanged: (value) {
                    setState(() {
                      notification = value;
                    });
                  },
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),

            child: Row(
              children: [
                const Icon(Icons.dark_mode),

                const SizedBox(width: 15),

                const Expanded(
                  child: Text("Dark Mode", style: TextStyle(fontSize: 18)),
                ),

                Switch(
                  value: darkMode,
                  onChanged: (value) {
                    setState(() {
                      darkMode = value;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Stats"),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: "Calendar",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }

  Widget buildItem({required IconData icon, required String title}) {
    return GestureDetector(
      onTap: () {
        print(title);
      },

      child: Container(
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.only(bottom: 10),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),

        child: Row(
          children: [
            Icon(icon),

            const SizedBox(width: 15),

            Expanded(child: Text(title, style: const TextStyle(fontSize: 18))),

            const Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
      ),
    );
  }
}
