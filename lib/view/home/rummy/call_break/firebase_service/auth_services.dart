
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthServices{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String userTable= "user_table";
  static const String userIdField= "user_id";
  static const String passWord= "password";
  static const String docIdField = "doc_id";
  static const String walletAmount = "wallet_amount";


  Future<DocumentSnapshot?> getUser(String userId) async{
  try{
    // dynamic res = await _firestore.collection(userTable).doc(userId).get();
    QuerySnapshot  querySnapshot  = await _firestore.collection(userTable)
        .where(userIdField ,isEqualTo:userId).limit(1).get();
        if (querySnapshot.docs.isNotEmpty) {
      return querySnapshot.docs.first;
    } else {
         return null;
    }

  }catch(e){
    return null;
  }
  }

  Future<String?>registerUser(String id, String pass)async{
    final roomCode = DateTime.now().millisecondsSinceEpoch.toString();
    DocumentReference docRef = _firestore.collection(userTable).doc(roomCode);
    await docRef.set({
      docIdField:docRef.id.toString(),
      userIdField:id,
      passWord:pass,
      walletAmount:500,
      "createdAt": DateTime.now().toIso8601String(),
    });
    await docRef.update({'doc_id': roomCode});
    return roomCode;
  }

 }