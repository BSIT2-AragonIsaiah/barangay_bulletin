import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../models/issue_report.dart';

class ReportFormScreen extends StatefulWidget {
  final IssueReport? report;

  const ReportFormScreen({
    super.key,
    this.report,
  });

  @override
  State<ReportFormScreen> createState() =>
      _ReportFormScreenState();
}

class _ReportFormScreenState
    extends State<ReportFormScreen> {

  final formKey = GlobalKey<FormState>();

  final titleController =
      TextEditingController();

  final descriptionController =
      TextEditingController();

  String? category;
  String? status;

  @override
  void initState() {
    super.initState();

    if (widget.report != null) {
      titleController.text =
          widget.report!.title;

      descriptionController.text =
          widget.report!.description;

      category =
          widget.report!.category;

      status =
          widget.report!.status;
    }
  }

  @override
  Widget build(BuildContext context) {

    final isEdit =
        widget.report != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit
              ? 'Edit Report'
              : 'New Report',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: formKey,

          child: SingleChildScrollView(
            child: Column(
              children: [

                // TITLE

                TextFormField(
                  controller:
                      titleController,

                  decoration:
                      const InputDecoration(
                    labelText: 'Title',
                  ),

                  validator: (value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Required';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // DESCRIPTION

                TextFormField(
                  controller:
                      descriptionController,

                  decoration:
                      const InputDecoration(
                    labelText: 'Description',
                  ),

                  maxLines: 5,

                  validator: (value) {
                    if (value == null ||
                        value.isEmpty) {
                      return 'Required';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // CATEGORY

                DropdownButtonFormField<String>(
                  value: category,

                  decoration:
                      const InputDecoration(
                    labelText: 'Category',
                  ),

                  items: const [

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

                const SizedBox(height: 16),

                // STATUS

                DropdownButtonFormField<String>(
                  value: status,

                  decoration:
                      const InputDecoration(
                    labelText: 'Status',
                  ),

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

                  onChanged: (value) {
                    setState(() {
                      status = value;
                    });
                  },

                  validator: (value) {
                    if (value == null) {
                      return 'Select status';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 24),

                // SAVE BUTTON

                SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    onPressed: () {

                      if (!formKey
                          .currentState!
                          .validate()) {
                        return;
                      }

                      final report =
                          IssueReport(

                        id: isEdit
                            ? widget.report!.id
                            : const Uuid().v4(),

                        title:
                            titleController.text,

                        description:
                            descriptionController
                                .text,

                        category:
                            category!,

                        status:
                            status!,

                        dateReported: isEdit
                            ? widget
                                .report!
                                .dateReported
                            : DateTime.now(),

                        isDeleted: false,

                        deletedAt: null,
                      );

                      Navigator.pop(
                        context,
                        report,
                      );
                    },

                    child: const Text(
                      'Save',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}