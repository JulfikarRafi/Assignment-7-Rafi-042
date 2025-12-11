import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/converter_page.dart';
import 'profile_page.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        // leading: Icon(Icons.home, color: Colors.blue),
        backgroundColor: Colors.blueGrey[200],
        foregroundColor: Colors.white,
        title: Text("Homepage"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: Icon(Icons.logout)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      drawer: NavigationDrawer(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text("Rafi"),
              accountEmail: Text("Rafi@gmail.com"),
            ),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.home),
            title: Text("Home"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
          ),
          ListTile(
  onTap: () {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ConverterPage()),
    );
  },
  leading: const Icon(Icons.currency_exchange, color: Color(0xFF9575CD)),
  title: const Text("Converter"),
),
        ],
      ),







      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Left Side Image
              Expanded(
                flex: 1,
                child: Image.asset(
                  'assets/images/cat.png',
                  height: 400,
                  fit: BoxFit.fill,
                ),
              ),

              SizedBox(width: 20),

              // Right Side Text & Buttons
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      "Hello, Welcome to our project!!",
                      style: GoogleFonts.lobster(
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        foregroundColor: Colors.white,
                        fixedSize: Size(100, 20),
                      ),
                      child: Text("Click"),
                    ),

                    SizedBox(height: 20),

                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.brown,
                        foregroundColor: Colors.white,
                        fixedSize: Size(100, 20),
                        shape: ContinuousRectangleBorder(),
                      ),
                      child: Text("Hello"),
                    ),

                    SizedBox(height: 20),

                    OutlinedButton(
                      onPressed: () {},
                      child: Text("OutlinedButton"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
