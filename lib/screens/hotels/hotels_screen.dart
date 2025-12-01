import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final searchString = StateProvider<String>((ref)=>"");

class HotelsScreen extends ConsumerWidget {
  const HotelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //var searchStringHolder = ref.watch(searchString.notifier).state;
    return Scaffold(
      body: SafeArea(
        top: true,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "Hotels in Kolhapur",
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
                    hintText: "Search for hotels",
                    hintStyle: TextStyle(color:Colors.grey,fontFamily: "Alexandria"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(30))
                    ),
                    suffixIcon: IconButton(
                      onPressed:() {
                        var searchStringHolder = ref.read(searchString.notifier).state;
                        context.push('/homescreen/hotels/search_results/$searchStringHolder');
                      }, 
                      icon: Icon(Icons.search,color: Colors.grey,)
                    ),
                    // iconColor: Colors.white,
                
                  ),
                  onChanged: (String value) => ref.watch(searchString.notifier).update((state)=>value),
                ),
              ),
              HotelsList(),
            ],
          ),
        ),
      ),
    );
  }
}

class HotelsList extends StatelessWidget {
  const HotelsList({super.key});

  Future<QuerySnapshot<Map<String, dynamic>>> getData() {
    return FirebaseFirestore.instance
        .collection('hotels')
        .where("City", isEqualTo: "Kolhapur")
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
                //return Text(snapshot.data!.docs.elementAt(index).data()['Name'],   style: TextStyle(color: Colors.white),);
                //print(snapshot.data!.docs.elementAt(index).id);
                return GestureDetector(
                  onTap: () {
                    String id  = snapshot.data!.docs.elementAt(index).id;
                    context.push('/homescreen/hotels/detailed_screen/$id');
                  },
                  child: ElementTile(
                    name: snapshot.data!.docs.elementAt(index).data()['Name'],
                    imageName:
                        snapshot.data!.docs.elementAt(index).data()['Image Name'],
                    category: 'hotels',
                    address:
                        snapshot.data!.docs.elementAt(index).data()['Address'],
                    rating: snapshot.data!.docs.elementAt(index).data()['Rating'],
                  ),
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

//Reference for images
class ElementTile extends StatefulWidget {
  const ElementTile({
    super.key,
    required this.name,
    required this.imageName,
    required this.category,
    required this.address,
    required this.rating,
  });

  final String name;
  final String imageName;
  final String category;
  final String address;
  final int rating;
  @override
  State<ElementTile> createState() => _ElementTileState();
}

class _ElementTileState extends State<ElementTile> {
  //const _ElementTile({super.key,required this.name,required this.imageName,required this.category});

  // final String name;
  // final String imageName;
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
      //final imageURI = Uri(scheme: 'http',host: )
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
    int rating = widget.rating;
    if (imageURL.isNotEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: Row(
          //mainAxisSize: MainAxisSize.min,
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
                      Text(
                        "Rating: $rating",
                        style: Theme.of(context).textTheme.bodySmall,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ElevatedButton(
            //   onPressed: null,
            //   child: Text('Book'),
            //   style: ElevatedButton.styleFrom(

            //     foregroundColor: Theme.of(context).colorScheme.secondary,
            //     backgroundColor: Theme.of(context).colorScheme.tertiary,
            //   ),
            // ),
          ],
        ),
      );
    } else {
      return Container();
    }
  }
}
