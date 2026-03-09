import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/material.dart';

class TripImageProvider extends EasyImageProvider {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> images;
  final int initialIndex;

  TripImageProvider({required this.images, this.initialIndex = 0});

  @override
  ImageProvider<Object> imageBuilder(BuildContext context, int index) {
    CachedNetworkImage? _image;

    if (images[index] != null) {
      _image = CachedNetworkImage(imageUrl: images[index].get("url"));
    }

    ImageProvider imageProvider = _image != null
        ? CachedNetworkImageProvider(
            images[index].get("url"),
          )
        : const CircularProgressIndicator() as ImageProvider<Object>;

    return imageProvider;
  }

  @override
  int get imageCount => images.length;
}
