import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class JobDetailScreen extends StatelessWidget {
  final String jobId;
  const JobDetailScreen({super.key, required this.jobId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Job Details', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
      ),
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: FirebaseFirestore.instance.collection('jobs').doc(jobId).get(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final data = snapshot.data!.data();
          if (data == null) return const Center(child: Text('Job not found', style: TextStyle(color: Colors.white)));

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(data['Company'] ?? 'Unknown Company', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                JobDetailItem(icon: Icons.work, title: 'Position', value: data['Position'] ?? ''),
                JobDetailItem(icon: Icons.location_on, title: 'Location', value: data['location'] ?? ''),
                JobDetailItem(icon: Icons.timeline, title: 'Experience', value: data['Experience'] ?? ''),
                JobDetailItem(icon: Icons.calendar_today, title: 'Posted On', value: data['Posted On'] ?? ''),
                JobDetailItem(icon: Icons.school, title: 'Qualification', value: (data['Qualification'] as List<dynamic>?)?.join(", ") ?? ''),
                JobDetailItem(icon: Icons.check_circle, title: 'Requirements', value: (data['Requirements'] as List<dynamic>?)?.join(", ") ?? ''),
                JobDetailItem(icon: Icons.attach_money, title: 'Salary', value: "${data['Salary']} k"),
                JobDetailItem(icon: Icons.work_outline, title: 'Job Type', value: data['jobtype'] ?? ''),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        onPressed: () {},
                        child: const Text('Apply Now', style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // IconButton(
                    //   onPressed: () {},
                    //   // icon: const Icon(Icons.favorite_border, color: Colors.white),
                    // )
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

class JobDetailItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const JobDetailItem({super.key, required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2C2C),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
