import 'package:flutter/material.dart';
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