import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'pages/tip_details.dart';

class TipsScreen extends StatelessWidget {
  final ThemeMode? themeMode;
  final VoidCallback? onToggleTheme;

  const TipsScreen({
    super.key,
    this.themeMode,
    this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Tips'),
        actions: [
          if (onToggleTheme != null)
            IconButton(
              tooltip: themeMode == ThemeMode.light
                  ? 'Switch to Dark'
                  : 'Switch to Light',
              icon: Icon(
                themeMode == ThemeMode.light ? Icons.dark_mode : Icons.light_mode,
              ),
              onPressed: onToggleTheme,
            ),
        ],
      ),
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('tips')
              .orderBy('createdAt', descending: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return const Center(child: Text('Failed to load tips'));
            }

            final docs = snapshot.data?.docs ?? [];

            if (docs.isEmpty) {
              return const Center(child: Text('No tips available yet'));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: docs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final data = docs[index].data() as Map<String, dynamic>? ?? {};
                final title = (data['title'] ?? 'Untitled Tip').toString();
                final content = (data['content'] ?? '').toString();
                final imageUrl = (data['imageUrl'] ?? '').toString();
                final writer = (data['writer'] ?? 'Anonymous').toString();

                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: imageUrl.isNotEmpty
                          ? Image.network(
                              imageUrl,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => _placeholderImage(),
                            )
                          : _placeholderImage(),
                    ),
                    title: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TipDetailsPage(
                            title: title,
                            content: content,
                            imageUrl: imageUrl,
                            writer: writer,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _placeholderImage() {
    return Container(
      width: 56,
      height: 56,
      color: Colors.grey.withValues(alpha: 0.2),
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported_outlined, size: 20),
    );
  }
}
