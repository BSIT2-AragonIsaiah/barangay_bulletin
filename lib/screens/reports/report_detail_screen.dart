import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../models/issue_report.dart';
import 'report_form_screen.dart';

class ReportDetailScreen extends StatefulWidget {
  final IssueReport report;

  const ReportDetailScreen({
    super.key,
    required this.report,
  });

  @override
  State<ReportDetailScreen> createState() =>
      _ReportDetailScreenState();
}

class _ReportDetailScreenState
    extends State<ReportDetailScreen> {

  late IssueReport report;

  final box = Hive.box<IssueReport>('issue_reports');

  @override
  void initState() {
    super.initState();
    report = widget.report;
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
                      ReportFormScreen(
                    report: report,
                  ),
                ),
              );

              if (result != null) {
                box.put(result.id, result);

                setState(() {
                  report = result;
                });
              }
            },
          ),

          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              report.isDeleted = true;
              report.deletedAt = DateTime.now();

              await box.put(
                report.id,
                report,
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
              report.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(report.category),

            const SizedBox(height: 20),

            Text(report.description),

            const SizedBox(height: 20),

		        DropdownButton<String>(
              value: report.status,

              items: const [
                DropdownMenuItem(
                  value: 'Pending',
                  child: Text('Pending'),
                ),

                DropdownMenuItem(
                  value: 'In Progress',
                  child: Text('In Progress'),
                ),

                DropdownMenuItem(
                  value: 'Resolved',
                  child: Text('Resolved'),
                ),
              ],

              onChanged: (value) async {
                setState(() {
                  report.status = value!;
                });

                await box.put(
                  report.id,
                  report,
                );
              },
            )
          ],
        ),
      ),
    );
  }
}