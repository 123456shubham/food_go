import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreen();
}

class _EditProfileScreen extends State<EditProfileScreen> {

  final _formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  TextEditingController timeController = TextEditingController();

  String genderValue = "Male";

  /// DATE PICKER
  Future<void> selectDate() async {

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      String formattedDate =
      DateFormat('dd MMM yyyy').format(pickedDate);

      setState(() {
        dateController.text = formattedDate;
      });
    }
  }

  /// TIME PICKER
  Future<void> selectTime() async {

    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime != null) {

      final now = DateTime.now();
      final dt = DateTime(
        now.year,
        now.month,
        now.day,
        pickedTime.hour,
        pickedTime.minute,
      );

      String formattedTime =
      DateFormat('hh:mm a').format(dt);

      setState(() {
        timeController.text = formattedTime;
      });
    }
  }

  /// TEXTFIELD DECORATION
  InputDecoration inputDecoration(String label, IconData icon) {

    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),

      filled: true,
      fillColor: Colors.white,

      contentPadding:
      const EdgeInsets.symmetric(vertical: 18, horizontal: 12),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade400,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Colors.black,
          width: 1.5,
        ),
      ),
    );
  }

  /// PROFILE IMAGE BOTTOM SHEET
  void showImageBottomSheet() {

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,

      builder: (context) {

        return Container(
          padding: const EdgeInsets.all(20),

          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(25),
            ),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Text(
                "Choose Profile Photo",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  /// CAMERA
                  Column(
                    children: [

                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.black,
                          child: Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      const Text("Camera"),
                    ],
                  ),

                  /// GALLERY
                  Column(
                    children: [

                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.black,
                          child: Icon(
                            Icons.photo,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      const Text("Gallery"),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "Cancel",
                  style: TextStyle(color: Colors.grey),
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text("Register"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Form(

          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// PROFILE IMAGE
              Center(
                child: Stack(
                  children: [

                    GestureDetector(
                      onTap: showImageBottomSheet,
                      child: const CircleAvatar(
                        radius: 50,
                        backgroundImage:
                        AssetImage('assets/images/boy.jpg'),
                      ),
                    ),

                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    )

                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// NAME
              TextFormField(
                controller: nameController,
                decoration:
                inputDecoration("Enter Name", Icons.person),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// EMAIL
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration:
                inputDecoration("Enter Email", Icons.email),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter email";
                  }
                  if (!value.contains("@")) {
                    return "Invalid email";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// PHONE
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration:
                inputDecoration("Phone Number", Icons.phone),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter phone number";
                  }
                  if (value.length < 10) {
                    return "Invalid phone number";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// DATE
              TextFormField(
                controller: dateController,
                readOnly: true,
                onTap: selectDate,
                decoration:
                inputDecoration("Select Date", Icons.calendar_month),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Select date";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// TIME
              TextFormField(
                controller: timeController,
                readOnly: true,
                onTap: selectTime,
                decoration:
                inputDecoration("Select Time", Icons.access_time),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Select time";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              /// GENDER
              const Text(
                "Select Gender",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                children: [

                  Expanded(
                    child: RadioListTile(
                      title: const Text("Male"),
                      value: "Male",
                      groupValue: genderValue,
                      onChanged: (value) {
                        setState(() {
                          genderValue = value!;
                        });
                      },
                    ),
                  ),

                  Expanded(
                    child: RadioListTile(
                      title: const Text("Female"),
                      value: "Female",
                      groupValue: genderValue,
                      onChanged: (value) {
                        setState(() {
                          genderValue = value!;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// SUBMIT BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: () {

                    if (_formKey.currentState!.validate()) {

                      String name = nameController.text;
                      String email = emailController.text;
                      String phone = phoneController.text;
                      String date = dateController.text;
                      String time = timeController.text;
                      String gender = genderValue;

                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Registration Data"),
                            content: Text(
                                "Name: $name\nEmail: $email\nPhone: $phone\nDate: $date\nTime: $time\nGender: $gender"),
                          );
                        },
                      );
                    }

                  },

                  child: const Text(
                    "Submit",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}