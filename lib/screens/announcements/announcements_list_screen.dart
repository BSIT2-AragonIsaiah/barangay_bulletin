import 'package:flutter/material.dart';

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