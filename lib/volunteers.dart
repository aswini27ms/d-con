import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const VolunteerApp());
}

class VolunteerApp extends StatelessWidget {
  const VolunteerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Volunteer App',
      home: VolunteerScreen(),
    );
  }
}

class VolunteerScreen extends StatefulWidget {
  const VolunteerScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _VolunteerScreenState createState() => _VolunteerScreenState();
}

class _VolunteerScreenState extends State<VolunteerScreen> {
  bool _agreeToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Volunteer'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Terms and Conditions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Checkbox(
                  value: _agreeToTerms,
                  onChanged: (value) {
                    setState(() {
                      _agreeToTerms = value!;
                    });
                  },
                ),
                const Text('I agree to the terms and conditions'),
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _agreeToTerms
                  ? () {
                      // Handle volunteer button press here
                      if (kDebugMode) {
                        print('Volunteer button pressed!');
                      }
                      // You can add more logic here for volunteering
                    }
                  : null,
              child: const Text('Volunteer'),
            ),
          ],
        ),
      ),
    );
  }
}