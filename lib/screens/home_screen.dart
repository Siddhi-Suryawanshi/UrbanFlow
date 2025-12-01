import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
//import 'package:urbanflow/authentication/auth_states.dart';
//import 'service_list_screen.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:urbanflow/storage/storage.dart';
// import 'package:riverpod/riverpod.dart';
//import 'package:gap/gap.dart';

class Homescreen extends StatelessWidget{
  const Homescreen({super.key});

  @override  
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Align(
          alignment: Alignment.centerRight,
          child: Text('URBANFLOW',style: Theme.of(context).textTheme.displaySmall,),
        ),
        leading: IconButton(
          onPressed: (){
            context.push('/homescreen/servicelistscreen');
            // Navigator.of(context).push(
            //   MaterialPageRoute(builder: (context)=>ServiceListScreen())
            // );
          }, 
          icon: Icon(Icons.menu,color: Colors.white,)
        )
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()async{
          context.push('/homescreen/camera');
        //Auth().signOut();
        },
        child: Icon(Icons.translate),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    Expanded(child: Text("Hotels in Kolhapur",style: Theme.of(context).textTheme.headlineLarge,softWrap: false,overflow: TextOverflow.ellipsis,)),
                    IconButton(onPressed: ()=> context.push('/homescreen/hotels'), icon: Icon(Icons.arrow_forward,color: Colors.white,)),
                  ],
                ),
              ),
              Divider(),
              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                height: 238,
                child: HorizotalScroller(category: 'hotels'),
              ),
              //Gap(10),
              Align(
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    Expanded(child: Text("Tourist Attraction in Kolhapur",style: Theme.of(context).textTheme.headlineLarge,softWrap: false,overflow: TextOverflow.ellipsis,)),
                    IconButton(onPressed: null, icon: Icon(Icons.arrow_forward,color: Colors.white,)),
                  ],
                ),
              ),
              Divider(),
              Container(
                margin: EdgeInsets.symmetric(vertical: 10),
                height: 238,
                child: HorizotalScroller(category: 'attractions'),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    Expanded(child: Text("Other Services",style: Theme.of(context).textTheme.headlineLarge,softWrap: false,overflow: TextOverflow.ellipsis,)),
                    IconButton(onPressed: null, icon: Icon(Icons.arrow_forward,color: Colors.white,)),
                  ],
                ),
              ),
              Divider(),
              ServiceScroller(),
              GestureDetector(
                onTap: () => context.push('/homescreen/servicelistscreen'),
                child: Container(
                  height: 50,
                  width: double.maxFinite,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary
                  ),
                  child: Center(
                    child: Text("See more",style: TextStyle(fontFamily: "Raleway",fontSize: 18,fontWeight: FontWeight.bold,color: Colors.black),),
                  ),
                ),
              )
              
            ],
          ),
        ),
      ),
    );
  }
}

class HorizotalScroller extends StatelessWidget{
  const HorizotalScroller({super.key,required this.category});

  final String category;

  Future<QuerySnapshot<Map<String,dynamic>>> getData(){
    return FirebaseFirestore.instance
    .collection(category)
    .where("City",isEqualTo: "Kolhapur")
    .get();
  }

  @override  
  Widget build(BuildContext context){
    //CollectionReference res = FirebaseFirestore.instance.collection('hotels');

    return FutureBuilder<QuerySnapshot<Map<String,dynamic>>>(
      builder: (context,snapshot){
        if(snapshot.hasData){
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context,index){
              //String imageName = snapshot.data!.docs.elementAt(index).data()['Image Name'];
              return GestureDetector(
                onTap: () {
                  if(category == 'hotels'){
                    String id  = snapshot.data!.docs.elementAt(index).id;
                    context.push('/homescreen/hotels/detailed_screen/$id');
                  }
                },
                child: ElementTile(name:snapshot.data!.docs.elementAt(index).data()['Name'],imageName: snapshot.data!.docs.elementAt(index).data()['Image Name'],category: category,)
                
              );
            },
            itemCount: 5,
          );
        }
        return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary,),);
      },
      
      future: getData(),
    );
  }
}

class ElementTile extends StatefulWidget{
  const ElementTile({super.key,required this.name,required this.imageName,required this.category});

  final String name;
  final String imageName;
  final String category;

  @override  
  State<ElementTile> createState() => _ElementTileState();
}

class _ElementTileState extends State<ElementTile>{
  //const _ElementTile({super.key,required this.name,required this.imageName,required this.category});

  // final String name;
  // final String imageName;
  String category = "";
  String imageURL = "";

  Future<void> getUrl()async{
    category = widget.category;
    String fetchedData = await FirebaseStorage.instance.ref().child("images/$category").child(widget.imageName).getDownloadURL();
    if (!mounted) return;
    setState(() {
      //final imageURI = Uri(scheme: 'http',host: )
      imageURL = fetchedData;
    });
  }

  @override  
  void initState(){
    super.initState();
    getUrl();
  }

  @override  
  Widget build(BuildContext context){
    if(imageURL.isNotEmpty){
      return SizedBox(
        width: 180,
        child: Padding(
          padding: EdgeInsets.fromLTRB(10, 0, 10, 10),
          child: Column(
            children: [
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: Image.network(
                  imageURL,
                  fit: BoxFit.cover,
                  
                  width: 180,
                  height: 180,
                  loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loading) {
                    if(loading == null) return child;
                    return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary,backgroundColor: Theme.of(context).colorScheme.primary,),);              
                  },
                  
                ),
              ),
              Row(
                children: [
                  Expanded(child: Text(widget.name,style: Theme.of(context).textTheme.titleSmall,softWrap: false,overflow: TextOverflow.ellipsis,)),
                  IconButton(onPressed: null, icon: Icon(Icons.more_vert,color: Colors.white,))
                ],
              ),
            ],
          ),
        ),
      );

    }
    else{
      return Container();
    }
  }
}

class ServiceScroller extends StatelessWidget{
  const ServiceScroller({super.key});

  @override  
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsetsDirectional.symmetric(vertical: 10),
      height: 238,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          //ServiceTile(),
          ServiceTile(icondata: Icons.directions_bus_filled_outlined),
          ServiceTile(icondata: Icons.local_hospital_outlined),
          ServiceTile(icondata: Icons.local_police_outlined),
        ],
      ),
    );
  }
}

class ServiceTile extends StatelessWidget{
  const ServiceTile({super.key, required this.icondata});

  final IconData icondata;

  @override  
  Widget build(BuildContext context){
    return Container(
      margin: EdgeInsets.all(10),
      height: 238,
      width: 180,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
      child: Center(
        child: Icon(icondata,color: Theme.of(context).colorScheme.secondary,size: 35,),
      ),
    );
  }
}

// Container(
//                 margin: EdgeInsets.symmetric(vertical: 10),
//                 height: 238,
//                 child: HorizotalScroller(category: 'attractions'),
//               ),