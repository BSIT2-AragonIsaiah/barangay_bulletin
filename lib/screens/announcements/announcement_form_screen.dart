import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../models/announcement.dart';

class AnnouncementFormScreen extends StatefulWidget {
  final Announcement? announcement;

  const AnnouncementFormScreen({
    super.key,
    this.announcement,
  });

  @override
  State<AnnouncementFormScreen> createState() =>
      _AnnouncementFormScreenState();
}

class _AnnouncementFormScreenState
    extends State<AnnouncementFormScreen> {

  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  String? category;
  bool isPinned = false;

  @override
  void initState() {
    super.initState();

    if (widget.announcement != null) {
      titleController.text = widget.announcement!.title;
      bodyController.text = widget.announcement!.body;
      category = widget.announcement!.category;
      isPinned = widget.announcement!.isPinned;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.announcement != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? 'Edit Announcement'
              : 'New Announcement',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
		),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),

              TextFormField(
                controller: bodyController,
                decoration: const InputDecoration(
                  labelText: 'Body',
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Required';
                  }

                  return null;
                },
              ),

              DropdownButtonFormField<String>(
                value: category,
                items: const [
                  DropdownMenuItem(
                    value: 'Info',
                    child: Text('Info'),
                  ),
                  DropdownMenuItem(
                    value: 'Event',                  
                    child: Text('Event'),
                  ),
                  DropdownMenuItem(
                    value: 'Emergency',
                    child: Text('Emergency'),
                  ),
                  DropdownMenuItem(
                    value: 'Health',
                    child: Text('Health'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    category = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Select category';
                  }

                  return null;
                },
              ),

              SwitchListTile(
                value: isPinned,
                title: const Text('Pinned'),
                onChanged: (value) {
                  setState(() {
                    isPinned = value;
                  });
                },
              ),

              ElevatedButton(
                onPressed: () {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }

                  final announcement = Announcement(
                    id: isEdit
                        ? widget.announcement!.id
                        : const Uuid().v4(),
                    title: titleController.text,
                    body: bodyController.text,
                    category: category!,
                    datePosted: isEdit
                        ? widget.announcement!.datePosted
                        : DateTime.now(),
                    isPinned: isPinned,
                    isDeleted: false,
                  );

                  Navigator.pop(context, announcement);
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}