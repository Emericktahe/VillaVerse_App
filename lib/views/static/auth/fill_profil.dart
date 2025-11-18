import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/textfield.dart';
import 'package:villaverse/views/controller/tools_ctl.dart';
import 'package:villaverse/views/static/auth/otp_page.dart';

class FillProfil extends StatelessWidget {
  FillProfil({super.key});
  final ToolsCtl ctl = Get.put(ToolsCtl());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ToolsCtl>(
      init: ToolsCtl(),
      builder: (ctl) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text("Fill your Profile"),
          ),
          body: Padding(
            padding: EdgeInsets.all(2),
            child: ListView(
              children: [
                SizedBox(
                  height: 100,
                  width: 100,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Ink(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue,
                          image: ctl.selectedImageFile != null
                              ? DecorationImage(
                                  image: FileImage(ctl.selectedImageFile!),
                                  fit: BoxFit.contain,
                                )
                              : null,
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Transform.translate(
                          offset: Offset(30, 15),
                          child: MaterialButton(
                            onPressed: ctl.openGallery,
                            minWidth: 30,
                            height: 30,
                            textColor: Colors.white,
                            color: Theme.of(context).colorScheme.secondary,
                            elevation: 2,
                            shape: CircleBorder(),
                            child: Icon(Icons.edit, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                CustomTextField(hintText: "Name"),
                SizedBox(height: 5),
                CustomTextField(hintText: "Nickname"),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: "Email",
                  suffixIcon: Icon(Icons.mail),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  obscureText: true,
                  hintText: ctl.dateFormat(),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.calendar_month),
                    onPressed: () => ctl.afficherDate(context),
                  ),
                ),
                SizedBox(height: 5),
                CustomTextField(
                  hintText: ctl.nomPays().isEmpty ? "Country" : "000 0000 000",
                  suffixIcon: CountryCodePicker(
                    onChanged: (country) {
                      ctl.updateCountry(country); // Met à jour le pays
                    },
                    initialSelection: ctl.codePays(),
                    favorite: ['CI', 'US', 'FR'],
                    showCountryOnly: false,
                    showOnlyCountryWhenClosed: false,
                    alignLeft: false,
                  ),
                ),
                SizedBox(height: 5),
                CustomDropdown(
                  items: ["Male", "Female", "Other"],
                  hint: "Select Gender",
                  selectedValue: ctl.selectedGender,
                  onChanged: (val) {
                    ctl.setGender(val);
                  },
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(5),
                  margin: EdgeInsets.only(right: 10, left: 10, top: 30),

                  child: ElevatedButton(
                    onPressed: () => Get.to(() => OtpPage()),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.blue[900],
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                    ),
                    child: Text(
                      "Continue",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
