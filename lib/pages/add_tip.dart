import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddTipPage extends StatefulWidget {
  const AddTipPage({super.key});

  @override
  State<AddTipPage> createState() => _AddTipPageState();
}

class _AddTipPageState extends State<AddTipPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _writerController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _imageUrlController.dispose();
    _writerController.dispose();
    super.dispose();
  }

  Future<void> _saveTip() async {
    if (!_formKey.currentState!.validate()) return;

    await FirebaseFirestore.instance.collection('tips').add({
      'title': _titleController.text.trim(),
      'content': _contentController.text.trim(),
      'imageUrl': _imageUrlController.text.trim(),
      'writer': _writerController.text.trim().isEmpty
          ? 'Anonymous'
          : _writerController.text.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Tip added successfully')),
    );

    _titleController.clear();
    _contentController.clear();
    _imageUrlController.clear();
    _writerController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Tip')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Title is required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _contentController,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Content'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Content is required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: const InputDecoration(labelText: 'Image URL (optional)'),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _writerController,
                  decoration: const InputDecoration(labelText: 'Writer (optional)'),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _saveTip,
                    child: const Text('Save Tip'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
