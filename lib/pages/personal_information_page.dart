import 'package:flutter/material.dart';
import 'package:myfirstwtf_app/widgets/custom_button.dart';
import 'package:myfirstwtf_app/widgets/hint_textfield.dart';
import 'package:myfirstwtf_app/widgets/password_textfield.dart';

class PersonalInformationPage extends StatefulWidget {
  const PersonalInformationPage({super.key});

  @override
  State<PersonalInformationPage> createState() =>
      _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Personal Information")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(radius: 50, child: Icon(Icons.person, size: 80)),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.blue,
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.camera_alt,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text("Full Name", style: TextStyle(fontWeight: FontWeight.w500)),
            SizedBox(height: 6),
            HintTextfield(hint: "Name"),
            SizedBox(height: 6),
            Text(
              "Email address",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            HintTextfield(hint: "Email"),
            SizedBox(height: 6),
            Text("Phone Number", style: TextStyle(fontWeight: FontWeight.w600)),
            HintTextfield(hint: "Phone Number"),
            SizedBox(height: 6),
            Text("Address", style: TextStyle(fontWeight: FontWeight.w600)),
            HintTextfield(hint: "Address"),
            SizedBox(height: 6),
            Text("Occupation", style: TextStyle(fontWeight: FontWeight.w600)),
            HintTextfield(hint: "Occupation"),
            SizedBox(height: 6),
            Text("Password", style: TextStyle(fontWeight: FontWeight.w600)),
            PasswordTextfield(),
            SizedBox(height: 30),

            CustomButton(text: "Update Profile", onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
