import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:urbanflow/authentication/auth_states.dart';

final showPassProvider = StateProvider<bool>((ref) => true);

final emailProvider = StateProvider<String>((ref)=>"");

final passwordProvider = StateProvider<String>((ref)=>"");
final confirmPasswordProvider = StateProvider<String>((ref)=>"");

class SignupScreen extends ConsumerWidget{
  const SignupScreen({super.key});

  @override  
  Widget build(BuildContext context, WidgetRef ref){
    final bool showPassState = ref.watch(showPassProvider);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 20,right: 20),
          child: Column(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("URBANFLOW",style: Theme.of(context).textTheme.displayLarge,),
              TextField(
                onChanged: (String value) => ref.watch(emailProvider.notifier).update((state)=>value),
                decoration: InputDecoration(
                  hintText: "Email",
                  hintStyle: TextStyle(color: const Color.fromARGB(255, 117, 153, 170),fontSize: 20),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary),
                  ),
                ),
                style: TextStyle(color: Colors.white,fontSize: 20),
              ),
              TextField(
                obscureText: showPassState,
                onChanged: (String value) => ref.watch(passwordProvider.notifier).update((state)=>value),
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: TextStyle(color: const Color.fromARGB(255, 117, 153, 170),fontSize: 20),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary),
                  ),
                  suffixIcon: IconButton(onPressed: (){ref.read(showPassProvider.notifier).update((state) => !state);}, icon: showPassState? const Icon(Icons.visibility_off):const Icon(Icons.visibility))
                ),
                style: TextStyle(color: Colors.white,fontSize: 20),
              ),
              TextField(
                obscureText: showPassState,
                onChanged: (String value) => ref.watch(confirmPasswordProvider.notifier).update((state)=>value),
                decoration: InputDecoration(
                  hintText: "Confirm Password",
                  hintStyle: TextStyle(color: const Color.fromARGB(255, 117, 153, 170),fontSize: 20),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Theme.of(context).colorScheme.tertiary),
                  ),
                  suffixIcon: IconButton(onPressed: (){ref.read(showPassProvider.notifier).update((state) => !state);}, icon: showPassState? const Icon(Icons.visibility_off):const Icon(Icons.visibility))
                ),
                style: TextStyle(color: Colors.white,fontSize: 20),
              ),
              GestureDetector(
                onTap: () async{
                  if(ref.read(passwordProvider.notifier).state == ref.read(confirmPasswordProvider.notifier).state){
                    try{
                      Auth().createUserWithEmailAndPassword(email: ref.read(emailProvider.notifier).state, password: ref.read(passwordProvider.notifier).state);
                    }on FirebaseAuthException catch (error){
                      if(error.code == 'invalid-email'){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => AlertDialog(title: Text("Invalid E-mail Entered.",style: TextStyle(color: Colors.white),),actions: [TextButton(onPressed:(){Navigator.of(context).pop();}, child: Text('Retry',style: TextStyle(color: Theme.of(context).colorScheme.secondary),))],)));
                      }
                      else if(error.code == 'email-already-in-use'){
                        
                        Navigator.push(context, MaterialPageRoute(builder: (context) => AlertDialog(title: Text("Email already in use. Login Instead.",style: TextStyle(color: Colors.white),),actions: [TextButton(onPressed:(){Navigator.of(context).pop();}, child: Text('Retry',style: TextStyle(color: Theme.of(context).colorScheme.secondary),))],)));
                      }
                    } catch (e){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AlertDialog(title: Text("Unknown Error.",style: TextStyle(color: Colors.white),),actions: [TextButton(onPressed:(){Navigator.of(context).pop();}, child: Text('Retry',style: TextStyle(color: Theme.of(context).colorScheme.secondary),))],)));
                    }
                  }
                  else{
                    Navigator.push(context, MaterialPageRoute(builder: (context) => AlertDialog(title: Text("Passwords don't match.",style: TextStyle(color: Colors.white),),actions: [TextButton(onPressed:(){Navigator.of(context).pop();}, child: Text('Retry',style: TextStyle(color: Theme.of(context).colorScheme.secondary),))],)));
                  }
                  if(Auth().isSignedIn()){
                    context.go("/homescreen");
                  }
                },
                
                child: Container(
                  padding: EdgeInsets.fromLTRB(20, 8, 20, 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.amber,
                  ),
                  child: Text("SIGNUP",style: TextStyle(fontSize: 18,fontFamily: "Alexandria",fontWeight: FontWeight.w400,color: Colors.black),),
                ),
              ),
              Column(
                children: [
                  Text("Already have an account",style: TextStyle(color: Colors.white),),
                  GestureDetector(
                    onTap: () {
                      //print(Auth().currentUser);
                      context.push("/loginscreen");
                    },
                    child: Text("Login here",style: TextStyle(color: Colors.blue),),
                  )
                ],
              )
              
              
              //ElevatedButton(onPressed: DoNothingAction.new, child: Text("Login",style: TextStyle(color: Colors.black),),style:ElevatedButton.styleFrom(backgroundColor: Colors.amber),)
            ],
          ),
        ),
      ),
    );
  }
}