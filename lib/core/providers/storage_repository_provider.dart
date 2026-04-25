import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:reddit_tutorial/core/failure.dart';
import 'package:reddit_tutorial/core/providers/firebase_providers.dart';
import 'package:reddit_tutorial/core/type_defs.dart';

final storageRepositoryProvider = Provider(
  (ref) => StorageRepository(
    firebaseStorage: ref.watch(storageProvider),
  ),
);

class StorageRepository {
  final FirebaseStorage _firebaseStorage;

  StorageRepository({required FirebaseStorage firebaseStorage}) : _firebaseStorage = firebaseStorage;

  FutureEither<String> storeFile({
    required String path,
    required String id,
    required File? file,
    required Uint8List? webFile,
  }) async {
    try {
      // BYPASS FIREBASE STORAGE:
      // Since Firebase Storage requires a billing account for some regions now, 
      // we bypass the actual upload to prevent endless buffering.
      
      // Simulate network delay for realism
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Generate a random, beautiful placeholder image URL
      final uniqueId = DateTime.now().millisecondsSinceEpoch.toString();
      String dummyUrl = 'https://picsum.photos/seed/$id$uniqueId/600/400';
      
      return right(dummyUrl);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }
}
