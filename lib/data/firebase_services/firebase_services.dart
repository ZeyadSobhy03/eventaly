import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eventaly/data/Dm/category_dm.dart';
import 'package:eventaly/data/Dm/event_Dm.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../Dm/user_dm.dart';

class FirebaseServices {
  // Firebase services will be implemented here'

  static CollectionReference<EventDm> getEventCollections() {
    FirebaseFirestore db =
        FirebaseFirestore.instance; // لازم اعمل دا عشان اتعامل مع firebase

    CollectionReference<EventDm> collectionEvent = db
        .collection('events')
        .withConverter<EventDm>(
          fromFirestore:
              (snapshot, options) => EventDm.fromJson(snapshot.data()!),

          toFirestore: (event, options) => event.toJson(),
        );
    return collectionEvent;
  }

  static Future<void> addEventToFirebase(EventDm eventDm) async {
    CollectionReference<EventDm> collectionEvent = getEventCollections();
    DocumentReference<EventDm> document = collectionEvent.doc();
    eventDm.id = document.id;
    await document.set(eventDm);
  }

  // انا عاوز وهو بيجيب events by if
  static Future<List<EventDm>> getEvents(CategoryDM category) async {
    CollectionReference<EventDm> collectionEvent = getEventCollections();
    var documentSnapShot =
        await collectionEvent
            .where(
              "categoryId",
              isEqualTo: category.id == '0' ? null : category.id,
            )
            .orderBy("dateTime")
            .get();
    List<EventDm> events =
        documentSnapShot.docs
            .map((documentSnapShot) => documentSnapShot.data())
            .toList();
    // events.sort(
    //   (event, nextEvent) => event.dateTime.compareTo(nextEvent.dateTime),
    // );
    return events;
  }

  static Stream<List<EventDm>> getEventRealTimeUpdate(
    CategoryDM category,
  ) async* {
    CollectionReference<EventDm> collectionEvent = getEventCollections();
    Stream<QuerySnapshot<EventDm>> snapshots =
        collectionEvent
            .where(
              "categoryId",
              isEqualTo: category.id == "0" ? null : category.id,
            )
            .orderBy("dateTime")
            .snapshots();
    Stream<List<EventDm>> eventStreams = snapshots.map(
      (querySnapshots) =>
          querySnapshots.docs
              .map((documentSnapShots) => documentSnapShots.data())
              .toList(),
    );
    yield* eventStreams;
  }

  // Authentication
  static Future<void> signUp(String email, String password, String name) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    UserDm user = UserDm(
      id: credential.user!.uid,
      name: name,
      email: email,
      password: password,
      eventFavouriteId: [],
    );
    await addUserToFirebase(user);
    print(" UserCredential ${credential.user!.uid}");
  }

  static Future<void> signIn(String email, String password) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    UserDm user = await getUserFromFireStore(credential.user!.uid);
    print(" name      ${user.name}");
    print(" email       ${user.email}");
    print(" id           ${user.id}");
    print(" UserCredential ${credential.user!.uid}");
    UserDm.currentUser = user; // Set the current user
  }


  // add user to firebase
  static CollectionReference<UserDm> getUserCollection() {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<UserDm> usersCollection = db
        .collection('Users')
        .withConverter<UserDm>(
          fromFirestore:
              (snapshot, options) => UserDm.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
    return usersCollection;
  }

  static Future<void> addUserToFirebase(UserDm userDm) {
    CollectionReference<UserDm> usersCollection = getUserCollection();
    DocumentReference<UserDm> document = usersCollection.doc(userDm.id);
    userDm.id = document.id;
    return document.set(userDm);
  }

  static Future<UserDm> getUserFromFireStore(String uid) async {
    CollectionReference<UserDm> usersCollection = getUserCollection();
    DocumentReference<UserDm> userDocument = usersCollection.doc(uid);
    DocumentSnapshot documentSnapshot = await userDocument.get();
    UserDm user = documentSnapshot.data() as UserDm;
    return user;
  }

  static Future<void> updateUser(UserDm userDm) async {
    CollectionReference<UserDm> usersCollection = getUserCollection();
    DocumentReference<UserDm> userDocument = usersCollection.doc(userDm.id);
    await userDocument.set(userDm);
  }

  static void addEventToFavourite(String eventId) async {
    UserDm user = UserDm.currentUser!;
    user.eventFavouriteId.add(eventId);
    await updateUser(user);
  }

  static Future<List<EventDm>> getEventFavourites() async {
    CollectionReference<EventDm> collectionEvent = getEventCollections();
    QuerySnapshot<EventDm> querySnapshot =
        await collectionEvent
            .where(
              FieldPath.documentId,
              whereIn: UserDm.currentUser!.eventFavouriteId,
            )
            .get();
    List<EventDm> favouriteEvents =
        querySnapshot.docs.map((docSnapshot) => docSnapshot.data()).toList();
    return favouriteEvents;
  }

  static void removeEventFromFavourite(String eventId) async {
    UserDm user = UserDm.currentUser!;
    user.eventFavouriteId.remove(eventId);
    await updateUser(user);
  }
  static void removeEventFromFireBase(String eventId)async{
    CollectionReference<EventDm> collectionEvent = getEventCollections();
    DocumentReference<EventDm> documentReference= collectionEvent.doc(eventId);
     await documentReference.delete();
  }
  static Future<void> updateEvent(EventDm eventDm) async {
    CollectionReference<EventDm> collectionEvent = getEventCollections();
    DocumentReference<EventDm> document = collectionEvent.doc(eventDm.id);
    await document.update(eventDm.toJson());
  }
  static Future<void>logout() async {
    await FirebaseAuth.instance.signOut();
     await GoogleSignIn().signOut(); // If you are using Google Sign-In
    UserDm.currentUser = null; // Clear the current user
  }
  static Future<void>forgetPassword(String email, ) async {
    await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  }

 static signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      return;
    }



    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Once signed in, return the UserCredential
   var userData= await FirebaseAuth.instance.signInWithCredential(credential);
    UserDm user = UserDm(

      id: userData.user!.uid,
      name: userData.user!.displayName ?? 'No Name',
      email: userData.user!.email ?? 'No Email',
      eventFavouriteId: [],
      password: '',
    );
    await addUserToFirebase(user);
    UserDm userDm = await getUserFromFireStore(userData.user!.uid);
    UserDm.currentUser = userDm; // Set the current user

  }



}

/*

 CollectionReference<Map<String, dynamic>> eventCollection = db.collection(
      'events',
    );
    DocumentReference<Map<String, dynamic>> document = eventCollection.doc();
    eventDm.id = document.id;
    return document.set(eventDm.toJson());
    {
    "id": id,
    }
 */
