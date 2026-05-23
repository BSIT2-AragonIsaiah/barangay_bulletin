import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../models/announcement.dart';
import '../../models/issue_report.dart';

class ArchiveScreen extends StatefulWidget {
  const ArchiveScreen({super.key});

  @override
  State<ArchiveScreen> createState() =>
      _ArchiveScreenState();
}

class _ArchiveScreenState
    extends State<ArchiveScreen> {

  final announcementBox =
      Hive.box<Announcement>(
          'announcements');

  final reportBox =
      Hive.box<IssueReport>(
          'issue_reports');

  @override
  Widget build(BuildContext context) {

    final deletedAnnouncements =
        announcementBox.values
            .where(
              (a) => a.isDeleted,
            )
            .toList();

    final deletedReports =
        reportBox.values
            .where(
              (r) => r.isDeleted,
            )
            .toList();

    return Scaffold(

    body: ValueListenableBuilder(

      valueListenable:
          announcementBox.listenable(),

      builder: (context, box, _) {

        return ListView(
        children: [

          // ANNOUNCEMENTS

          const Padding(
            padding:
                EdgeInsets.all(16),

            child: Text(
              'Deleted Announcements',

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          ...deletedAnnouncements
              .map(
            (announcement) {

              return Card(

                margin:
                    const EdgeInsets
                        .all(8),

                child: ListTile(

                  title: Text(
                    announcement.title,
                  ),

                  subtitle: Text(
                    announcement.category,
                  ),

                  trailing: Row(

                    mainAxisSize:
                        MainAxisSize.min,

                    children: [

                      // RESTORE

                      IconButton(

                        icon:
                            const Icon(
                          Icons.restore,
                        ),

                        onPressed:
                            () async {

                          announcement
                                  .isDeleted =
                              false;

                          announcement
                              .deletedAt = null;

                          await announcementBox
                              .put(
                            announcement.id,
                            announcement,
                          );

                          setState(() {});
                        },
                      ),

                      // DELETE FOREVER

                      IconButton(

                        icon:
                            const Icon(
                          Icons.delete_forever,
                        ),

                        onPressed:
                            () async {

                          await announcementBox
                              .delete(
                            announcement.id,
                          );

                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // REPORTS

          const Padding(
            padding:
                EdgeInsets.all(16),

            child: Text(
              'Deleted Reports',

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),

          ...deletedReports.map(
            (report) {

              return Card(

                margin:
                    const EdgeInsets
                        .all(8),

                child: ListTile(

                  title:
                      Text(
                    report.title,
                  ),

                  subtitle:
                      Text(
                    report.category,
                  ),

                  trailing: Row(

                    mainAxisSize:
                        MainAxisSize.min,

                    children: [

                      // RESTORE

                      IconButton(

                        icon:
                            const Icon(
                          Icons.restore,
                        ),

                        onPressed:
                            () async {

                          report.isDeleted =
                              false;

                          report.deletedAt =
                              null;

                          await reportBox
                              .put(
                            report.id,
                            report,
                          );

                          setState(() {});
                        },
                      ),

                      // DELETE FOREVER

                      IconButton(

                        icon:
                            const Icon(
                          Icons.delete_forever,
                        ),

                        onPressed:
                            () async {

                          await reportBox
                              .delete(
                            report.id,
                          );

                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      );
    },
  ),
);
  }
}