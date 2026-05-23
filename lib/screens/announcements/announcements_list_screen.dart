import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../models/announcement.dart';
import 'announcement_detail_screen.dart';
import 'announcement_form_screen.dart';

class AnnouncementsListScreen extends StatefulWidget {
  const AnnouncementsListScreen({super.key});

  @override
  State<AnnouncementsListScreen> createState() =>
      _AnnouncementsListScreenState();
}

class _AnnouncementsListScreenState
    extends State<AnnouncementsListScreen> {

  final box = Hive.box<Announcement>('announcements');

  String selectedCategory = 'All';

  List<Announcement> getAnnouncements() {
    List<Announcement> announcements =
        box.values.where((a) => !a.isDeleted).toList();

    if (selectedCategory != 'All') {
      announcements = announcements
          .where((a) => a.category == selectedCategory)
          .toList();
    }

    announcements.sort((a, b) {
      if (a.isPinned && !b.isPinned) {
        return -1;
      }

      if (!a.isPinned && b.isPinned) {
        return 1;
      }

      return b.datePosted.compareTo(a.datePosted);
    });

    return announcements;
  }

  @override
  Widget build(BuildContext context) {
    final announcements = getAnnouncements();

    return Scaffold(
      body: Column(
        children: [
	        SingleChildScrollView(
            scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            buildChip('All'),
                            buildChip('Info'),
                            buildChip('Event'),
                            buildChip('Emergency'),
                            buildChip('Health'),
                          ],
                        ),
                      ),
          Expanded(
            child: announcements.isEmpty
                ? const Center(
                    child: Text('No announcements available'),
                  )
                : ListView.builder(
                    itemCount: announcements.length,
                    itemBuilder: (context, index) {
                      final announcement = announcements[index];

                      return ListTile(
                        leading: announcement.isPinned
                            ? const Icon(Icons.push_pin)
                            : null,
                        title: Text(announcement.title),
                        subtitle: Text(announcement.category),
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  AnnouncementDetailScreen(
                                announcement: announcement,
                              ),
                            ),
                          );

                          setState(() {});
                        },
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        heroTag: 'announcements_fab',
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AnnouncementFormScreen(),
            ),
          );

          if (result != null) {
            box.put(result.id, result);
            setState(() {});
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget buildChip(String label) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: ChoiceChip(
        label: Text(label),
        selected: selectedCategory == label,
        onSelected: (_) {
          setState(() {
            selectedCategory = label;
          });
        },
      ),
    );
  }
}