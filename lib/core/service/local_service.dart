import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:hive/hive.dart';

class LocalService {
  Future<BoxCollection> getCollectionRef()async{
    final Directory tempDir = await getTemporaryDirectory();

    final collection = await BoxCollection.open(
      'NewsDataBase', // Name of your database
      {'news'}, // Names of your boxes
      path: tempDir.path, // Path where to store your boxes (Only used in Flutter / Dart IO)
    );
    return collection;
  }
}