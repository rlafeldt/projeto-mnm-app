import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'package:projeto_mnm/widgets/mylogininput.dart';
import 'package:path/path.dart' as Path;

class AdminTripsScreen extends StatefulWidget {
  const AdminTripsScreen({super.key});

  @override
  State<AdminTripsScreen> createState() => _AdminTripsScreenState();
}

class _AdminTripsScreenState extends State<AdminTripsScreen> {
  final _form = GlobalKey<FormState>();
  var _isLoadingLink = false;
  var _isLoadingImage = false;
  var _enteredLink = '';
  double val = 0;

  List<File> _image = [];
  CollectionReference? imgRef;
  firebase_storage.Reference? ref;

  final ImagePicker _picker = ImagePicker();

  chooseImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) {
      return;
    }
    setState(() {
      _image.add(File(pickedFile.path));
    });
    if (pickedFile.path == null) retrieveLostData();
  }

  clearImages() {
    setState(() {
      _image.clear();
    });
  }

  Future<void> retrieveLostData() async {
    final LostDataResponse response = await _picker.retrieveLostData();
    if (response.isEmpty) {
      return;
    }
    if (response.file != null) {
      setState(() {
        _image.add(File(response.file!.path));
      });
    } else {
      // print(response.file);
    }
  }

  Future uploadFile() async {
    setState(() {
      _isLoadingImage = true;
    });
    int i = 1;

    var countRef =
        firebase_storage.FirebaseStorage.instance.ref().child('images');

    countRef.delete();
    var imageCount = countRef.listAll();
    // print(imageCount);

    var collection = FirebaseFirestore.instance.collection('pictures');
    var snapshots = await collection.get();
    for (var doc in snapshots.docs) {
      await doc.reference.delete();
    }

    for (var img in _image) {
      setState(() {
        val = i / _image.length;
      });
      ref = firebase_storage.FirebaseStorage.instance
          .ref()
          .child('images/${Path.basename(img.path)}');

      await ref!.putFile(img).whenComplete(() async {
        await ref!.getDownloadURL().then((value) {
          imgRef!.add({'url': value});
          i++;
          Get.closeAllSnackbars();
          Get.snackbar("Success", "Images uploaded!",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.withOpacity(0.1),
              colorText: Colors.green);
        });
      });
    }
    setState(() {
      _isLoadingImage = false;
    });
  }

  @override
  void initState() {
    imgRef = FirebaseFirestore.instance.collection('pictures');
    super.initState();
  }

  void _submitLink() async {
    setState(() {
      _isLoadingLink = true;
    });
    final isValid = _form.currentState!.validate();
    if (!isValid) {
      setState(() {
        _isLoadingLink = false;
      });

      return;
    }

    _form.currentState!.save();

    try {
      await FirebaseFirestore.instance.collection("trips").doc("link").update({
        'link': _enteredLink,
      }).whenComplete(() {
        _form.currentState!.reset();
        Get.closeAllSnackbars();
        Get.snackbar("Success", "Link updated!",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withOpacity(0.1),
            colorText: Colors.green);
      });
    } catch (error) {
      setState(() {
        _isLoadingLink = false;
      });
    }

    setState(() {
      _isLoadingLink = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Form(
            key: _form,
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 100),
                  Text("Update trips link:",
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge!
                          .copyWith(fontSize: 24)),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: MyLoginInput(
                      textField: TextFormField(
                        cursorColor: Colors.black,
                        textInputAction: TextInputAction.next,
                        textCapitalization: TextCapitalization.none,
                        autocorrect: false,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            if (value!.contains('https://')) {
                              return "Link must contain https://";
                            } else {
                              return 'Please enter a valid link.';
                            }
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _enteredLink = value!;
                        },
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.only(top: 15),
                          border: InputBorder.none,
                          hintText: "Link",
                          hintStyle: Theme.of(context).textTheme.bodyMedium,
                          prefixIcon: const Padding(
                            padding: EdgeInsets.all(14),
                            child: Icon(
                              LineAwesomeIcons.link,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (_isLoadingLink)
                    CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  if (!_isLoadingLink)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      height: 45,
                      child: ElevatedButton(
                        onPressed: _submitLink,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.onPrimary,
                        ),
                        child: Text(
                          "upload link".toUpperCase(),
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 70),
                  Text("Update trip pictures:",
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge!
                          .copyWith(fontSize: 24)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.25,
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: Padding(
                        padding: const EdgeInsets.fromLTRB(8.0, 0, 8, 8),
                        child: Column(
                          children: [
                            if (_image.isNotEmpty)
                              Align(
                                alignment: Alignment.topRight,
                                child: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      clearImages();
                                    });
                                  },
                                  icon: const Icon(LineAwesomeIcons.trash),
                                  color: Colors.black,
                                ),
                              ),
                            Expanded(
                              child: Stack(
                                children: [
                                  GridView.builder(
                                      itemCount: _image.length + 1,
                                      gridDelegate:
                                          const SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: 3),
                                      itemBuilder: (context, index) {
                                        return index == 0
                                            ? Center(
                                                child: IconButton(
                                                  icon: const Icon(
                                                    Icons.add,
                                                    color: Colors.black,
                                                  ),
                                                  onPressed: () {
                                                    !_isLoadingImage
                                                        ? chooseImage()
                                                        : null;
                                                  },
                                                ),
                                              )
                                            : Container(
                                                margin: const EdgeInsets.all(3),
                                                decoration: BoxDecoration(
                                                  image: DecorationImage(
                                                      image: FileImage(
                                                          _image[index - 1]),
                                                      fit: BoxFit.cover),
                                                ),
                                              );
                                      }),
                                ],
                              ),
                            ),
                          ],
                        )),
                  ),
                  if (_isLoadingImage)
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Uploading",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          CircularProgressIndicator(
                            color: Theme.of(context).colorScheme.onPrimary,
                            value: val,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).colorScheme.onPrimary),
                          ),
                        ],
                      ),
                    ),
                  if (!_isLoadingImage)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      height: 45,
                      child: ElevatedButton(
                        onPressed: () {
                          uploadFile().whenComplete(() => _image.clear());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).colorScheme.onPrimary,
                        ),
                        child: Text(
                          "Upload images".toUpperCase(),
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: Colors.white,
                                  ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
