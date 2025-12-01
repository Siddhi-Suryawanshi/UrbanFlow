import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class AttractionsSearchResults extends StatelessWidget {
  const AttractionsSearchResults({super.key, required this.attractionName});
  final String attractionName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Results for '$attractionName'",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              Divider(),
              AttractionsList(attractionName: attractionName),
            ],
          ),
        ),
      ),
    );
  }
}

class AttractionsList extends StatelessWidget {
  const AttractionsList({super.key, required this.attractionName});
  final String attractionName;

  Future<QuerySnapshot<Map<String, dynamic>>> getData() {
    return FirebaseFirestore.instance
        .collection('attractions')
        .where("Name", isEqualTo: attractionName)
        .get();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return Flexible(
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return ElementTile(
                  name: snapshot.data!.docs.elementAt(index).data()['Name'],
                  imageName:
                      snapshot.data!.docs.elementAt(index).data()['Image Name'],
                  category: 'attractions',
                  address:
                      snapshot.data!.docs.elementAt(index).data()['Address'],
                );
              },
              itemCount: snapshot.data!.size,
            ),
          );
        }
        return Center(child: CircularProgressIndicator());
      },
    );
  }
}

class ElementTile extends StatefulWidget {
  const ElementTile({
    super.key,
    required this.name,
    required this.imageName,
    required this.category,
    required this.address,
  });

  final String name;
  final String imageName;
  final String category;
  final String address;

  @override
  State<ElementTile> createState() => _ElementTileState();
}

class _ElementTileState extends State<ElementTile> {
  String category = "";
  String imageURL = "";

  Future<void> getUrl() async {
    category = widget.category;
    String fetchedData =
        await FirebaseStorage.instance
            .ref()
            .child("images/$category")
            .child(widget.imageName)
            .getDownloadURL();
    if (!mounted) return;
    setState(() {
      imageURL = fetchedData;
    });
  }

  @override
  void initState() {
    super.initState();
    getUrl();
  }

  @override
  Widget build(BuildContext context) {
    if (imageURL.isNotEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Image.network(
                imageURL,
                fit: BoxFit.cover,

                width: 130,
                height: 130,
                loadingBuilder: (
                  BuildContext context,
                  Widget child,
                  ImageChunkEvent? loading,
                ) {
                  if (loading == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.primary,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        widget.name,
                        style: Theme.of(context).textTheme.titleSmall,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        widget.address,
                        style: Theme.of(context).textTheme.bodySmall,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }
}
