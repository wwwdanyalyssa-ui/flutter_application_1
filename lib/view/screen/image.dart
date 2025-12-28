import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImageController extends GetxController {
  // متغير لحفظ الصورة
  final pickedImage = Rxn<File>();
  final pickedCard = Rxn<File>();
  var imagepath = ''.obs;
  var imageadded = false.obs;
  var cardpath = ''.obs;
  var cardadded = false.obs;

  // دالة لاختيار صورة
  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      pickedImage.value = File(image.path);
      imagepath.value = image.path;
      imageadded.value = true;
    } else {
      imageadded.value = false;
    }
  }

  Future<void> pickCard() async {
    final ImagePicker picker = ImagePicker();
    final XFile? card = await picker.pickImage(source: ImageSource.gallery);

    if (card != null) {
      pickedCard.value = File(card.path);
      cardpath.value = card.path;
      cardadded.value = true;
    } else {
      cardadded.value = false;
    }
  }
}
