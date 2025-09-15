import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Disaster Text',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late TextEditingController _locationController;
  late TextEditingController _necessityController;
  late TextEditingController _phoneNumberController;
  final Logger _logger = Logger();

  String? _selectedDisaster;
  final List<String> _disasters = [
    'Avalanche',
    'Cold wave',
    'Cyclone',
    'Earthquake',
    'Flood',
    'Gas or Chemical Leakage',
    'Heat wave',
    'Landslide',
    'Forest fire',
    'Nuclear Radiological Emergencies',
    'Tsunami',
    'Other'
  ]; // Add your disaster types here

  bool _showOtherTextField = false;

  @override
  void initState() {
    super.initState();
    _locationController = TextEditingController();
    _necessityController = TextEditingController();
    _phoneNumberController = TextEditingController();
  }

  @override
  void dispose() {
    _locationController.dispose();
    _necessityController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EMERGENCY',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.teal,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'DISASTER NAME:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedDisaster,
                    onChanged: (value) {
                      setState(() {
                        _selectedDisaster = value;
                        if (value == 'Other') {
                          _showOtherTextField = true;
                        } else {
                          _showOtherTextField = false;
                        }
                      });
                    },
                    items: _disasters.map((disaster) {
                      return DropdownMenuItem<String>(
                        value: disaster,
                        child: Text(disaster),
                      );
                    }).toList(),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                if (_showOtherTextField)
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.0),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Other Disaster Type',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'LOCATION:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 5),
            TextField(
              controller: _locationController,
              maxLines: 1,
              decoration: const InputDecoration(
                hintText: 'Type here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'NECESSITY:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 5),
            TextField(
              controller: _necessityController,
              maxLines: 1,
              decoration: const InputDecoration(
                hintText: 'Type here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'PHONE NUMBER:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const SizedBox(height: 5),
            TextField(
              controller: _phoneNumberController,
              keyboardType: TextInputType.phone,
              maxLines: 1,
              decoration: const InputDecoration(
                hintText: 'Type here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String disasterName = _selectedDisaster ?? '';
                String location = _locationController.text.trim();
                String necessity = _necessityController.text.trim();
                String phoneNumber = _phoneNumberController.text.trim();

                if (disasterName.isNotEmpty && location.isNotEmpty && necessity.isNotEmpty && phoneNumber.isNotEmpty) {
                  // Handle the entered data, for example, send it to a server or process it further
                  _logger.i('Entered data - Disaster Name: $disasterName, Location: $location, Necessity: $necessity, Phone Number: $phoneNumber');
                  // Reset the text fields after processing
                  _locationController.clear();
                  _necessityController.clear();
                  _phoneNumberController.clear();
                } else {
                  // Show a message or alert if any of the fields are empty
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Error'),
                      content: const Text('Please fill in all the fields.'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
