import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final TextEditingController _nameController =
      TextEditingController(text: 'MS Dhoni'); // Replace with actual name
  final TextEditingController _emailController =
      TextEditingController(text: 'msdhoni7@gmail.com'); // Replace with actual email
  final TextEditingController _phoneController =
      TextEditingController(text: '+91 1234567890'); // Replace with actual phone number
  final TextEditingController _dobController =
      TextEditingController(text: '07/07/1981'); // Replace with actual DOB
  bool _isVolunteer = false; // Replace with actual value
  bool _isEditing = false;
  late ImagePicker _imagePicker;
  XFile? _imageFile;

  @override
  void initState() {
    super.initState();
    _imagePicker = ImagePicker();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _getImage() async {
    final pickedFile = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = pickedFile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
            },
            icon: Icon(_isEditing ? Icons.done : Icons.edit),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Profile Information',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: _getImage,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundImage: _imageFile != null
                          ? FileImage(File(_imageFile!.path))
                          : const AssetImage('assets/profile_photo.png') as ImageProvider<Object>, // Cast AssetImage to ImageProvider
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildProfileField('Name', _nameController, width: 150), // Set width to 150
                  const SizedBox(height: 10),
                  _buildProfileField('Email', _emailController, width: 250), // Set width to 250
                  const SizedBox(height: 10),
                  _buildProfileField('Phone Number', _phoneController, width: 200), // Set width to 200
                  const SizedBox(height: 10),
                  _buildProfileField('Date of Birth', _dobController, width: 150), // Set width to 150
                  const SizedBox(height: 10),
                  Center(child: _buildVolunteerCheckbox()), // Centering the "I am a volunteer" text and checkbox
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileField(String label, TextEditingController controller, {double width = double.infinity}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center, // Align items to center
      children: [
        Text(
          '$label:',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        _isEditing
            ? SizedBox(
                width: width,
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(vertical: 10), // Adjust vertical padding
                  ),
                ),
              )
            : Text(
                controller.text,
                style: const TextStyle(fontSize: 16),
              ),
      ],
    );
  }

  Widget _buildVolunteerCheckbox() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // Center the row horizontally
      children: [
        Checkbox(
          value: _isVolunteer,
          onChanged: _isEditing
              ? (value) {
                  setState(() {
                    _isVolunteer = value!;
                  });
                }
              : null,
        ),
        const Text('I am a volunteer'),
      ],
    );
  }
}
