import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../models/announcement.dart';
import 'announcement_form_screen.dart';

class AnnouncementDetailScreen extends StatefulWidget {
  final Announcement announcement;

  const AnnouncementDetailScreen({
    super.key,
    required this.announcement,
  });

  @override
  State<AnnouncementDetailScreen> createState() =>
      _AnnouncementDetailScreenState();
}

class _AnnouncementDetailScreenState
    extends State<AnnouncementDetailScreen> {

  late Announcement announcement;

  final box = Hive.box<Announcement>('announcements');

  @override
  void initState() {
    super.initState();
    announcement = widget.announcement;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      AnnouncementFormScreen(
                    announcement: announcement,
                  ),
                ),
              );

              if (result != null) {
                box.put(result.id, result);

                setState(() {
                  announcement = result;
                });
              }
            },
          ),

          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              announcement.isDeleted = true;
              announcement.deletedAt = DateTime.now();

              await box.put(
                announcement.id,
                announcement,
              );

              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              announcement.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(announcement.category),

            const SizedBox(height: 20),

            Text(announcement.body),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                setState(() {
                  announcement.isPinned =
                      !announcement.isPinned;
                });

                await box.put(
                  announcement.id,
                  announcement,
                );
              },
              child: Text(
                announcement.isPinned
                    ? 'Unpin'
                    : 'Pin',
              ),
            ),
          ],
        ),
      ),
    );
  }
}