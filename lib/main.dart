// Lab L3 · registration form.
//
// Event flow you will build (Steps 3–5):
//   onPressed → _register() → validate() → every validator
//     invalid: red messages under the fields
//     valid:   setState(_count++), SnackBar 'Registered: <name> (<id>)', clear
import 'package:flutter/material.dart';
import 'validators.dart';

void main() => runApp(const RegisterApp());

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Lab L3', home: RegisterPage());
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  static const String _studentId = '67110577';

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();
  int _count = 0;

  @override
  void dispose() {
    for (final c in [_name, _id, _email, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    final name = _name.text.trim();
    final id = _id.text.trim();

    setState(() => _count++);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Registered: $name ($id)')));

    for (final c in [_name, _id, _email, _year]) {
      c.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lab L3 · $_studentId')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: validateName,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _id,
              decoration: const InputDecoration(labelText: 'Student ID'),
              validator: validateStudentId,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: validateEmail,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _year,
              decoration: const InputDecoration(labelText: 'Year'),
              validator: validateYear,
            ),
            const SizedBox(height: 16),
            FilledButton(onPressed: _register, child: const Text('Register')),
            const SizedBox(height: 16),
            Text('Registered: $_count'),
          ],
        ),
      ),
    );
  }
}
