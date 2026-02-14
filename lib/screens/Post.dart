import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class Post extends StatefulWidget {
  const Post({super.key});

  @override
  State<Post> createState() => _PostState();
}

class _PostState extends State<Post> {
  final postController = TextEditingController();
  final dataref = FirebaseDatabase.instance.ref('Post');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Create a post"),centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 10,),
            TextFormField(
              cursorColor: Colors.white,
              style: TextStyle(color: Colors.white),
              controller: postController,
              maxLines: 4,
              decoration: InputDecoration(
                  hint: Text("What is in your mind?", style: TextStyle(color: Colors.white),),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: BorderSide(color: Colors.white),
                  ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
                    onPressed: () async{
                      try{
                        await dataref.push().set({
                          'title': postController.text,
                          'createdAt': DateTime.now().toString(),
                        });
                        Get.snackbar(
                          "Post created successfully",
                          "Done",
                          backgroundColor: Colors.black,
                          colorText: Colors.white,
                          duration: Duration(seconds: 3),

                        );
                      }
                      catch(e) {
                        Get.snackbar(
                          "Error",
                          "Post can't be created",
                          backgroundColor: Colors.black,
                          colorText: Colors.white,
                          duration: Duration(seconds: 3),

                        );
                      }

                    },
                    child: Text("Post"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
