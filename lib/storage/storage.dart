import 'package:firebase_storage/firebase_storage.dart';

class Storage {
  Storage();

  //final FirebaseStorage _storage = FirebaseStorage.instance; 

  //final _storageRef = FirebaseStorage.instance.ref();

  final hotelImagesRef = FirebaseStorage.instance.ref().child("hotel_images");
}