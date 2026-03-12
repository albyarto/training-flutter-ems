import 'package:flutter/material.dart';

class FormTab extends StatefulWidget {
  const FormTab({super.key});

  @override
  State<FormTab> createState() => _FormTabState();
}

class _FormTabState extends State<FormTab> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _submittedName = '';

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    setState(() {
      _submittedName = _usernameController.text;
    });

    // Show Dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return CustomAlertDialog(username: _usernameController.text);
      },
    ).then((value) {
      if (!mounted) return;
      if (value != null && value == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Welcome $_submittedName!')),
        );
        _usernameController.clear();
        _passwordController.clear();
        setState(() {
          _submittedName = '';
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Form TextField Example',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _usernameController,
            autofocus: true,
            decoration: InputDecoration(
              labelText: 'Username',
              hintText: 'Enter your username',
              prefixIcon: const Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (text) {
              // Example of onChanged
            },
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _passwordController,
            obscureText: true,
            decoration: InputDecoration(
              labelText: 'Password',
              hintText: 'Enter your password',
              prefixIcon: const Icon(Icons.lock),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            keyboardType: TextInputType.visiblePassword,
            onSubmitted: (_) => _handleSubmit(),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _handleSubmit,
            style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                )),
            child: const Text('Submit Data', style: TextStyle(fontSize: 16)),
          ),
          if (_submittedName.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('Last Submitted: $_submittedName',
                textAlign: TextAlign.center),
          ]
        ],
      ),
    );
  }
}

// Extracted Widget for Dialog Content
class CustomAlertDialog extends StatelessWidget {
  final String username;

  const CustomAlertDialog({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Confirm Submission'),
      content: Text('Are you sure you want to submit data for $username?'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context, false); // Cancel
          },
          child: const Text('Cancel', style: TextStyle(color: Colors.red)),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, true); // Confirm
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
