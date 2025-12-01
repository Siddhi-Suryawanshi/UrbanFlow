import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class JobSearchResult extends StatelessWidget {
  final String category;
  const JobSearchResult({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Results for $category...",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Divider(color: Colors.white54),
              Expanded(child: JobList(category: category)),
            ],
          ),
        ),
      ),
    );
  }
}

class JobList extends StatelessWidget {
  final String category;
  const JobList({super.key, required this.category});

  Stream<QuerySnapshot<Map<String, dynamic>>> getJobs() {
    return FirebaseFirestore.instance
        .collection('jobs')
        .where(
          Filter.or(
            Filter(
              "category",isEqualTo: category
            ),
            Filter(
              "Company",isEqualTo: category
            )
          )
        )        //.where("category", isEqualTo: category)
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: getJobs(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return const Center(
              child: Text("No jobs found.", style: TextStyle(color: Colors.white)),
            );
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final job = docs[index].data();
              final jobId = docs[index].id;
              return JobTile(
                name: job['Company'] ?? 'Unknown',
                location: job['location'] ?? 'Unknown',
                Salary: job['Salary']?.toString() ?? 'N/A',
                jobId: jobId,
              );
            },
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}

class JobTile extends StatelessWidget {
  final String name;
  final String location;
  final String Salary;
  final String jobId;

  const JobTile({
    super.key,
    required this.name,
    required this.location,
    required this.Salary,
    required this.jobId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
      context.push('/homescreen/Jobs/job_details_screen/$jobId');
    },
    child: Card(
      color: const Color(0xFF2C2C2C),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left side (company name + location)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    location,
                    style: TextStyle(color: Colors.grey[400]),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            // Right side (salary + Apply button)
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "$Salary k",
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () {
                      // Add Apply logic here
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      "Apply",
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    ),
   );
    
  }
}
