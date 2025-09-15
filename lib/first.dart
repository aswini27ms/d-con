import 'package:flutter/material.dart';
import 'profile_page.dart'; // Import the ProfilePage

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DCON', style: TextStyle(fontSize: 20)),
        centerTitle: true, // Aligns the title text to the center
        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              // Add functionality for profile icon
              // For example, you can navigate to the profile page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text('COMMUNITY RESILIENCE'),
            ),
            _buildExpandableListTile(
              context,
              'Donation',
              ['Money Payment', 'Supplies'],
            ),
            ListTile(
              title: const Text('Emergency'),
              onTap: () {
                // Navigate to the EmergencyPage
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EmergencyPage()),
                );
              },
            ),
            _buildExpandableListTile(
              context,
              'Officials',
              ['NGO', 'Volunteers'],
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text('Middle of the screen'),
      ),
    );
  }
}

Widget _buildExpandableListTile(
    BuildContext context, String title, List<String> items) {
  return ExpansionTile(
    title: Text(title),
    children: items.map((item) {
      return ListTile(
        title: Text(item),
        onTap: () {
          // Navigate to next page or perform action
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => NextPage(item)),
          );
        },
      );
    }).toList(),
  );
}

class NextPage extends StatelessWidget {
  final String itemName;

  const NextPage(this.itemName, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(itemName),
      ),
      body: const Center(
        child: Text('This is the next page'),
      ),
    );
  }
}

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency'),
      ),
      body: const Center(
        child: Text('This is the Emergency page'),
      ),
    );
  }
}
