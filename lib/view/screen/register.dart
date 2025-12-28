import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/view/screen/login.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:get/get.dart';
import 'image.dart';

import '../../core/components/crud.dart';
import '../../core/constant/linkapi.dart';
import '../widget/TextFiled.dart';
import '../widget/button.dart';
import 'Home.dart';
import 'wait.dart';

class register extends StatelessWidget {
  GlobalKey<FormState> formstate = GlobalKey();
  Crud _crud = Crud();

  XFile? imagefile;
  DateTime? birthdaydate;
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController birthday = TextEditingController();

  final imageController = Get.put(ImageController());
  final cardController = Get.put(ImageController());

  uploadImage(XFile image) {
    imagefile = image;
  }

  Future<void> signUp(BuildContext context) async {
    var responseregister = await _crud.postRequest(linkeregister, {
      "firstName": firstName.text,
      "lastName": lastName.text,
      "phoneNumber": phoneNumber.text,
      "password": password.text,
    });

    if (responseregister != null) {
      print("Response: $responseregister");

      if (responseregister['status'] == 201) {
        if (responseregister['data']['is_approved'] == 1) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const Home()),
            (Route<dynamic> route) => false,
          );
        } else {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const Waiting()),
            (Route<dynamic> route) => false,
          );
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Register failed")));
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No response from server")));
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1930),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != birthdaydate) {
      birthdaydate = picked;
      birthday.text = "${picked.day}/${picked.month}/${picked.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.grey,
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Image.asset('assets/Images/logo.png'),

                Padding(
                  padding: EdgeInsets.all(20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "7".tr,
                          style: const TextStyle(
                            fontSize: 40,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: CustomTextField(
                                key: const ValueKey("firstName"),
                                hintText: "12".tr,
                                obscureText: false,
                                controller: firstName,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: CustomTextField(
                                key: const ValueKey("lastName"),
                                hintText: "13".tr,
                                obscureText: false,
                                controller: lastName,
                              ),
                            ),
                          ],
                        ),

                        TextField(
                          key: const ValueKey("phoneNumber"),
                          controller: phoneNumber,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                          decoration: InputDecoration(
                            labelText: "3".tr,
                            prefixIcon: Icon(Icons.numbers),
                          ),
                        ),
                        CustomTextField(
                          key: const ValueKey("password"),
                          hintText: "4".tr,
                          obscureText: true,
                          controller: password,
                        ),
                        const SizedBox(height: 5),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Obx(
                              () => ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      imageController.imageadded.value
                                      ? Colors.green
                                      : Colors.grey[200],
                                ),
                                onPressed: () {
                                  imageController.pickImage();
                                  imageController.imageadded.value = true;
                                },
                                label: Text("9".tr),
                                icon: const Icon(Icons.add_a_photo),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Obx(
                              () => ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      cardController.cardadded.value
                                      ? Colors.green
                                      : Colors.grey[200],
                                ),
                                onPressed: () {
                                  cardController.pickCard();
                                  cardController.cardadded.value = true;
                                },
                                label: Text("10".tr),
                                icon: const Icon(Icons.credit_card),
                              ),
                            ),
                          ],
                        ),

                        TextField(
                          controller: birthday,
                          readOnly: true,
                          decoration: InputDecoration(
                            labelText: "11".tr,
                            prefixIcon: const Icon(Icons.date_range),
                          ),
                          onTap: () => _selectDate(context),
                        ),

                        button(
                          hinttext: "7".tr,
                          onPressed: () {
                            print("completed");
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Home()),
                            );
                          },
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("8".tr),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("2".tr),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
