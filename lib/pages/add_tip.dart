import 'package:flutter/material.dart';

class AddTipPage extends StatefulWidget {
  const AddTipPage({super.key});

  @override
  State<AddTipPage> createState() => _AddTipPageState();
}

class _AddTipPageState extends State<AddTipPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _tipController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Tip'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _tipController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Enter your tip',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Tip cannot be empty';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Tip Added Successfully')),
                      );
                      _tipController.clear();
                    }
                  },
                  child: const Text('Save Tip'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
