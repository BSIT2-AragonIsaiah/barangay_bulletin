import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../models/issue_report.dart';

import '../../widgets/status_badge.dart';

import 'report_detail_screen.dart';
import 'report_form_screen.dart';

class ReportsListScreen extends StatefulWidget {
  const ReportsListScreen({super.key});

  @override
  State<ReportsListScreen> createState() =>
      _ReportsListScreenState();
}

class _ReportsListScreenState
    extends State<ReportsListScreen> {

  final box =
      Hive.box<IssueReport>('issue_reports');

  String selectedStatus = 'All';
  String selectedCategory = 'All';

  List<IssueReport> getReports() {

    List<IssueReport> reports =
        box.values
            .where((r) => !r.isDeleted)
            .toList();

    // STATUS FILTER

    if (selectedStatus != 'All') {
      reports = reports
          .where(
            (r) =>
                r.status ==
                selectedStatus,
          )
          .toList();
    }

    // CATEGORY FILTER

    if (selectedCategory != 'All') {
      reports = reports
          .where(
            (r) =>
                r.category ==
                selectedCategory,
          )
          .toList();
    }

    // SORT NEWEST FIRST

    reports.sort(
      (a, b) => b.dateReported
          .compareTo(
              a.dateReported),
    );

    return reports;
  }

  @override
  Widget build(BuildContext context) {

    final reports = getReports();

    return Scaffold(

      body: Column(
        children: [

          // STATUS FILTER

          SingleChildScrollView(
            scrollDirection:
                Axis.horizontal,

            child: Row(
              children: [

                buildStatusChip(
                    'All'),

                buildStatusChip(
                    'Pending'),

                buildStatusChip(
                    'In Progress'),

                buildStatusChip(
                    'Resolved'),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // CATEGORY FILTER

          Padding(
            padding:
                const EdgeInsets.all(8),

            child:
                DropdownButtonFormField<
                    String>(

              value:
                  selectedCategory,

              items: const [

                DropdownMenuItem(
                  value: 'All',
                  child: Text('All'),
                ),

                DropdownMenuItem(
                  value: 'Road',
                  child: Text('Road'),
                ),

                DropdownMenuItem(
                  value: 'Power',
                  child: Text('Power'),
                ),

                DropdownMenuItem(
                  value: 'Water',
                  child: Text('Water'),
                ),

                DropdownMenuItem(
                  value: 'Safety',
                  child: Text('Safety'),
                ),

                DropdownMenuItem(
                  value: 'Other',
                  child: Text('Other'),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  selectedCategory =
                      value!;
                });
              },
            ),
          ),

          // LIST

          Expanded(
            child: reports.isEmpty
                ? const Center(
                    child: Text(
                      'No reports available',
                    ),
                  )

                : ListView.builder(

                    itemCount:
                        reports.length,

                    itemBuilder:
                        (context, index) {

                      final report =
                          reports[index];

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

                          trailing:
                              StatusBadge(
                            status:
                                report
                                    .status,
                          ),

                          onTap:
                              () async {

                            await Navigator
                                .push(

                              context,

                              MaterialPageRoute(
                                builder:
                                    (_) =>
                                        ReportDetailScreen(
                                  report:
                                      report,
                                ),
                              ),
                            );

                            setState(() {});
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton(
            heroTag: 'reports_fab',
        child:
            const Icon(Icons.add),

        onPressed: () async {

          final result =
              await Navigator.push(

            context,

            MaterialPageRoute(
              builder:
                  (_) =>
                      const ReportFormScreen(),
            ),
          );

          if (result != null) {

            await box.put(
              result.id,
              result,
            );

            setState(() {});
          }
        },
      ),
    );
  }

  Widget buildStatusChip(
      String label) {

    return Padding(
      padding:
          const EdgeInsets.all(4),

      child: ChoiceChip(

        label: Text(label),

        selected:
            selectedStatus ==
                label,

        onSelected: (_) {

          setState(() {
            selectedStatus =
                label;
          });
        },
      ),
    );
  }
}