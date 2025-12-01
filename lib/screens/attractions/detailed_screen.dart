import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AttractionDetailedScreen extends StatelessWidget {
  const AttractionDetailedScreen({super.key, required this.docId});
  final String docId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future:
            FirebaseFirestore.instance
                .collection('attractions')
                .doc(docId)
                .get(),
        builder: (
          BuildContext context,
          AsyncSnapshot<DocumentSnapshot> snapshot,
        ) {
          if (snapshot.hasError) {
            return const Text("Something went Wrong");
          }
          if (snapshot.hasData && !snapshot.data!.exists) {
            return const Text("Document does not exist");
          }
          if (snapshot.connectionState == ConnectionState.done) {
            Map<String, dynamic> data =
                snapshot.data!.data() as Map<String, dynamic>;
            return SingleChildScrollView(
              child: Column(
                children: [
                  AttractionImage(imageName: data['Image Name']),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['Name'],
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        Gap(5),
                        Text(
                          data['Description'],
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Gap(8),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                  vertical: 5,
                                  horizontal: 13,
                                ),
                                height: 45,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.tertiary,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(15),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    'Navigate',
                                    style: TextStyle(
                                      fontFamily: "Alexandria",
                                      fontSize: 20,
                                      color:
                                          Theme.of(
                                            context,
                                          ).colorScheme.onSecondary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
          return CircularProgressIndicator();
        },
      ),
    );
  }
}

class AttractionImage extends StatefulWidget {
  const AttractionImage({super.key, required this.imageName});
  final String imageName;

  @override
  State<AttractionImage> createState() => _AttractionImage();
}

class _AttractionImage extends State<AttractionImage> {
  String imageUrl = "";

  Future<void> getUrl() async {
    String name = widget.imageName;
    String fetchedData =
        await FirebaseStorage.instance
            .ref()
            .child("images/attractions/$name")
            .getDownloadURL();
    if (!mounted) return;
    setState(() {
      imageUrl = fetchedData;
    });
  }

  @override
  void initState() {
    super.initState();
    getUrl();
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isNotEmpty) {
      return Image.network(
        height: 400,
        width: double.maxFinite,
        imageUrl,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return CircularProgressIndicator();
        },
        fit: BoxFit.fill,
      );
    } else {
      return Container();
    }
  }
}
