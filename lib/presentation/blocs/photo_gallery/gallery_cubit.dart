import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/photo_gallery_model.dart';

class PhotoGalleryCubit extends Cubit<List<PhotoGallery>> {
  PhotoGalleryCubit() : super([]);

  void loadFakeGallery() {
    emit([
      PhotoGallery(
        date: "December, 2024",
        images: List.generate(
            24, (index) => "https://picsum.photos/seed/$index/200/300"),
      ),
      PhotoGallery(
        date: "November, 2024",
        images: List.generate(
            24, (index) => "https://picsum.photos/seed/${index + 24}/200/300"),
      ),
    ]);
  }
}
