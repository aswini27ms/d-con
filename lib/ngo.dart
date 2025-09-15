import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'NGO Information Submission',
      home: InformationSubmissionScreen(),
    );
  }
}

class InformationSubmissionScreen extends StatelessWidget {
  const InformationSubmissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NGO Information Submission'),
      ),
      body: const InformationForm(),
    );
  }
}

class InformationForm extends StatefulWidget {
  const InformationForm({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _InformationFormState createState() => _InformationFormState();
}

class _InformationFormState extends State<InformationForm> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController certificatesDescriptionController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Name'),
          ),
          const SizedBox(height: 12.0),
          TextField(
            controller: contactNumberController,
            decoration: const InputDecoration(labelText: 'Contact Number'),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 12.0),
          TextField(
            controller: emailController,
            decoration: const InputDecoration(labelText: 'Email'),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 12.0),
          TextField(
            controller: certificatesDescriptionController,
            decoration: const InputDecoration(labelText: 'Certificates Description'),
          ),
          const SizedBox(height: 20.0),
          ElevatedButton(
            onPressed: () {
              submitInformation(context);
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  void submitInformation(BuildContext context) {
    String name = nameController.text.trim();
    String contactNumber = contactNumberController.text.trim();
    String email = emailController.text.trim();
    String certificatesDescription =
        certificatesDescriptionController.text.trim();

    // Validate the form fields (you can add more validation logic as needed)
    if (name.isEmpty ||
        contactNumber.isEmpty ||
        email.isEmpty ||
        certificatesDescription.isEmpty) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Error'),
            content: const Text('Please fill out all fields.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
      return;
    }

    // Display submitted information in console (for testing purposes)
    if (kDebugMode) {
      print('Name: $name');
    }
    if (kDebugMode) {
      print('Contact Number: $contactNumber');
    }
    if (kDebugMode) {
      print('Email: $email');
    }
    if (kDebugMode) {
      print('Certificates Description: $certificatesDescription');
    }

    // Show a dialog to confirm submission (can be replaced with actual submission logic)
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Information Submitted'),
          content: const Text('Thank you for your submission!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    // Clear the form after submission
    nameController.clear();
    contactNumberController.clear();
    emailController.clear();
    certificatesDescriptionController.clear();
  }
}