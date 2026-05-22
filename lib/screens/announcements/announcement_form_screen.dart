import 'package:flutter/material.dart';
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