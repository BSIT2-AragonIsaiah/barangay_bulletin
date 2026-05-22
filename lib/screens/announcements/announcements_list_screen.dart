import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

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
}