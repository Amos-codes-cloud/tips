import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key})

  @override
  Widget build(BuildContext context) {
    final tips = [
      'Never Give Up',
      'Stay Consistent',
      'Believe in Yourself',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Success Tips'),
        centerTitle: true,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                tips[index],
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // open tip details later
              },
            ),
          );
        },
      ),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        elevation: 0,
      ),
      body: const Center(
        child: Text(
          'Welcome to Success Tips 🚀',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        elevation: 0,
      ),
      
      body: const Center(
        child: Text(
          'Welcome to Success Tips 🚀',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
