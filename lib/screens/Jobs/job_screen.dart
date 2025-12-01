import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final searchString = StateProvider<String>((ref)=>"");

class JobScreen extends ConsumerWidget {
  const JobScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref){
    return Scaffold(
      body: SafeArea(
        top:true,
        child: Padding(
          padding:const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child:Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Search For Jobs",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              Divider(),

              Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  onTapOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
                  decoration: InputDecoration(
                    hintText: "Search for Jobs",
                    hintStyle: TextStyle(color:Colors.grey,fontFamily: "Alexandria"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30))
                    ),
                    suffixIcon: IconButton(
                      onPressed:() {
                        // var searchStringHolder = ref.read(searchString.notifier).state;
                        // final category = "IT";
                        // context.push('/homescreen/Jobs/job_result_screen/$category');
                        String category = ref.read(searchString.notifier).state;
                        context.push('/homescreen/Jobs/job_result_screen/$category');
                      }, 
                      icon: Icon(Icons.search,color: Colors.grey,)
                    ),
                  ),
                  onChanged: (String value) => ref.watch(searchString.notifier).update((state)=>value),
                ),
              ),

              const SizedBox(height: 20),

              // Cards section (IT Sector, Finance, etc.)
              Expanded(
                child: ListView(
                  children: [
                    GestureDetector(
                      child: _buildJobCard(
                        icon: Icons.laptop_mac,
                        label: "IT Sector",
                        context: context,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      child: _buildJobCard(
                        icon: Icons.account_balance_wallet_outlined,
                        label: "Finance",
                        context: context,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      child: _buildJobCard(
                        icon: Icons.account_balance,
                        label: "Government",
                        context: context,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      child: _buildJobCard(
                        icon: Icons.business_center,
                        label: "Management",
                        context: context,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      child: _buildJobCard(
                        icon: Icons.local_hospital,
                        label: "Healthcare",
                        context: context,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ))
      )
    );
  }

 Widget _buildJobCard({IconData? icon, required String label, required BuildContext context}) {
  return InkWell(
    onTap: () {
      // This is the correct path to navigate
      final category = label;
      print("Tapped on $category");  // Debug check
      context.push('/homescreen/Jobs/job_result_screen/$category');
    },
    borderRadius: BorderRadius.circular(15),
    child: Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 40, 40, 40),
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      child: Row(
        children: [
          if (icon != null)
            Icon(icon, color: Colors.white, size: 30),
          if (icon != null)
            const SizedBox(width: 15),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
        ],
      ),
    ),
  );
}

}
