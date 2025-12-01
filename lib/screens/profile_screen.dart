import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:urbanflow/authentication/auth_states.dart';
class ProfileScreen extends StatelessWidget{
  const ProfileScreen({super.key});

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
            context.go('/homescreen');
            // Navigator.of(context).push(
            //   MaterialPageRoute(builder: (context)=>ServiceListScreen())
            // );
          }, 
          icon: Icon(Icons.home,color: Colors.white,)
        )
      ),
      
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
            child: Column(
              children: [
                Text('Explore the services at UrbanFlow',style: Theme.of(context).textTheme.headlineLarge,),
                Divider(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: Auth().signOut, 
                  child: Text("Sign Out",style: TextStyle(color: Colors.black,fontFamily: "Raleway",fontWeight: FontWeight.bold)
                )
                )
              ],
  
            ),
          ),
        ),
      ),
    );
  }
}