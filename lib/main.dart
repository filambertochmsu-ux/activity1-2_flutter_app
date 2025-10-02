import 'package:flutter/material.dart';
import 'views/home_page.dart';
import 'views/services_page.dart';
import 'views/booking_page.dart';
import 'views/portfolio_page.dart';
import 'views/about_page.dart';
import 'views/chat_page.dart';
import 'views/ios_page.dart';

void main() {
  runApp(const PhotographyStudioApp());
}

class PhotographyStudioApp extends StatelessWidget {
  const PhotographyStudioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PixelPerfect',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  static const List<Widget> _bottomPages = <Widget>[
    HomePage(),
    ServicesPage(),
    AboutPage(),
    IOSPage(),
  ];

  void _onItemTapped(int index) => setState(() => _selectedIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PixelPerfect Photography Studio"),
        backgroundColor: Colors.purple,
      ),
      body: _bottomPages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.photo_camera), label: "Services"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone_iphone),
            label: "iOS",
          ),
        ],
      ),

      // 🔹 Drawer added here
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.purple),
              child: Text("Menu",
                  style: TextStyle(color: Colors.white, fontSize: 20)),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text("Booking"),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const BookingPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Portfolio"),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PortfolioPage()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Inquiry Chat"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const ChatPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
