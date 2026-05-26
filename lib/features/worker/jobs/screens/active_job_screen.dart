import 'package:flutter/material.dart';
class ActiveJobScreen extends StatelessWidget { final String jobId; const ActiveJobScreen({super.key, required this.jobId}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Active Job')), body: Center(child: Text('Active Job: $jobId'))); }
