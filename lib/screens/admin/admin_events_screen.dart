import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'package:projeto_mnm/widgets/mylogininput.dart';

class AdminEventsScreen extends StatefulWidget {
  const AdminEventsScreen({super.key});

  @override
  State<AdminEventsScreen> createState() => _AdminEventsScreenState();
}

class _AdminEventsScreenState extends State<AdminEventsScreen> {
  final _form = GlobalKey<FormState>();
  var _isLoadingLink = false;
  var _enteredLink = '';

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
      await FirebaseFirestore.instance.collection("events").doc("link").update({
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
                  const SizedBox(height: 270),
                  Text("Update events signup link:",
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
                  const SizedBox(height: 140),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
