import 'package:flutter/material.dart';
//import 'package:flutter_creating_tabs/item1.dart';
import 'item1.dart';

/*
  In this project, theres a navigation drawer. Clicking on the items in the drawer will open a different screen (the code for the items are in item1.dart)
*/
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomePage(), // Changed: Separated home page logic
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  // contains tab navigation logic
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Tab and Drawer Navigation',
          ), // Added title for clarity
          // bottom: const TabBar(
          //   tabs: [
          //     Tab(icon: Icon(Icons.directions_car)),
          //     Tab(icon: Icon(Icons.directions_transit)),
          //     Tab(icon: Icon(Icons.directions_bike)),
          //   ],
          // ),
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 45, 125, 191),
                ),
                child: Text(
                  'Drawer Header',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.list), // icon
                title: const Text('Item 1'),
                onTap: () {
                  Navigator.pop(context); // Close drawer
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FirstRoute()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.list), // icon
                title: const Text('Item 2'),
                onTap: () {
                  Navigator.pop(context); // Close drawer
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SecondRoute(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Icon(Icons.directions_car, size: 100),
            Icon(Icons.directions_transit, size: 100),
            Icon(Icons.directions_bike, size: 100),
          ],
        ),
        // tab at the bottom of the screen
        bottomNavigationBar: Material(
          //color: Colors.blue,
          child: TabBar(
            // Ensure the border fills the whole tab area
            indicatorSize: TabBarIndicatorSize.tab,
            // Define the border for the SELECTED tab
            indicator: BoxDecoration(
              border: Border.all(
                color: Color.fromARGB(255, 45, 125, 191),
                width: 1.0,
              ),
            ),
            tabs: [
              Tab(icon: Icon(Icons.directions_car)),
              Tab(icon: Icon(Icons.directions_transit)),
              Tab(icon: Icon(Icons.directions_bike)),
            ],
          ),
        ),
      ),
    );
  }
}
