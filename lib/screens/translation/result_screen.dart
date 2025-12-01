import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
//import 'package:html_unescape/html_unescape.dart';

class ResultScreen extends StatelessWidget {
  final String text;

  const ResultScreen({super.key, required this.text});

  Future<String> translate(String message)async{
    Uri url = Uri.parse('https://translation.googleapis.com/language/translate/v2?target=en&key=AIzaSyBcjvWvqiYGFXNdL4X7rUPd-Ih8yTEiXlQ&q=$message');
    final response = await http.post(url);
    if(response.statusCode == 200){
      final body = json.decode(response.body);
      final translations = body['data']['translations'] as List;
      final translation = translations.first;
      return translation['translatedText'];

    }
    else{
      return "Something went wrong";

    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Align(
                  alignment: Alignment.centerRight,
                  child: Text('Translate Text', style: Theme.of(context).textTheme.headlineLarge,)
                ),
        ),
        body: FutureBuilder<String>(
          future: translate(text), 
          builder: (BuildContext context, AsyncSnapshot snapshot){
            if(snapshot.hasData){
              return Padding(
                padding: const EdgeInsets.all(10),
                child: Center(
                  child: Text(snapshot.data,style: TextStyle(fontFamily: "Alexandria",color: Colors.white),),
                ),
              );
            }
            return CircularProgressIndicator();
          }
        )
      );
}