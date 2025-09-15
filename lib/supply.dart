import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class SupplyVerificationForm extends StatefulWidget {
  const SupplyVerificationForm({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SupplyVerificationFormState createState() => _SupplyVerificationFormState();
}

class _SupplyVerificationFormState extends State<SupplyVerificationForm> {
  final TextEditingController _requirementController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  bool _supplied = false;

  @override
  void dispose() {
    _requirementController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _submitForm() {
    String requirement = _requirementController.text;
    String quantity = _quantityController.text;

    // Process the form data (e.g., send to backend, validate, etc.)
    if (kDebugMode) {
      print('Requirement: $requirement');
    }
    if (kDebugMode) {
      print('Quantity Supplied: $quantity');
    }
    if (kDebugMode) {
      print('Supplied: $_supplied');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supply Verification'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter Requirement:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: _requirementController,
              decoration: const InputDecoration(
                hintText: 'Enter the requirement',
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Enter Quantity Supplied:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: _quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Enter the quantity',
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Checkbox(
                  value: _supplied,
                  onChanged: (value) {
                    setState(() {
                      _supplied = value!;
                    });
                  },
                ),
                const Text('Supplied'),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supply Verification Form',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SupplyVerificationForm(),
    );
  }
}