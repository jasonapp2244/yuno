import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/core/routes/app_routes_const.dart';
import 'package:yuno/view/client/auth/details_view2.dart';
import 'package:yuno/widgets/button.dart';
import 'package:yuno/widgets/dropdown.dart';

class DetailsView extends StatefulWidget {
  const DetailsView({super.key});

  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  final TextEditingController _dateController = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null && mounted) {
      final formattedDate =
          '${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}';
      _dateController.text = formattedDate;
    }
  }

  String? selectedGender;
  String? selectedOrientation;
  final List<String> orientations = [
    'Heterosexual',
    'Homosexual',
    'Bisexual',
    'Asexual',
    'Pansexual',
    'Other',
  ];

  final List<String> genders = [
    'Female',
    'Male',
    'Non-binary',
    'Prefer not to say',
  ];

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 5,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [SvgPicture.asset(AppIcons.back)],
              ),
              LinearProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColor.primary),
                color: AppColor.primary,
                value: 0.5,
                minHeight: 7,
              ),
              Row(
                children: [
                  SvgPicture.asset("assets/icons/circle-left.svg"),
                  Text(
                    'Basic Demographic Info',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.36,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,

                children: [
                  Text(
                    'Personal Details',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      letterSpacing: -1.50,
                    ),
                  ),
                ],
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              TextField(
                controller: _dateController,
                readOnly: true, // very important
                onTap: () => _selectDate(context),
                decoration: InputDecoration(
                  suffixText: "DD/MM/YYYY",
                  labelText: "Select Date",
                  border: OutlineInputBorder(),
                ),
              ),

              CustomDropDown<String>(
                hint: "Gender",
                value: selectedGender,
                items: genders
                    .map(
                      (gender) => DropdownMenuItem<String>(
                        value: gender,
                        child: Text(gender),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedGender = value;
                  });
                },
              ),
              CustomDropDown<String>(
                hint: "Select your orientation",
                value: selectedOrientation,
                items: orientations
                    .map(
                      (orientation) => DropdownMenuItem<String>(
                        value: orientation,
                        child: Text(orientation),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedOrientation = value;
                  });
                },
              ),
              Spacer(),
              Button(
                label: "Next",
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => DetailsView2()),
                  // );
                  context.push(AppRoutesConst.details2);
                },
              ),
              SizedBox(height: 5),

              // Your existing UI components go here
            ],
          ),
        ),
      ),
    );
  }
}

// class DatePickerTextField extends StatefulWidget {
//   const DatePickerTextField({super.key});

//   @override
//   State<DatePickerTextField> createState() => _DatePickerTextFieldState();
// }

// class _DatePickerTextFieldState extends State<DatePickerTextField> {
//   final TextEditingController _dateController = TextEditingController();

//   @override
//   void dispose() {
//     _dateController.dispose();
//     super.dispose();
//   }

//   Future<void> _selectDate(BuildContext context) async {
//     DateTime? pickedDate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );

//     if (pickedDate != null) {
//       final formattedDate =
//           '${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}';
//       _dateController.text = formattedDate;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Date Picker TextField")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: TextField(
//           controller: _dateController,
//           readOnly: true, // very important
//           onTap: () => _selectDate(context),
//           decoration: InputDecoration(
//             labelText: "Select Date",
//             suffixIcon: Icon(Icons.calendar_today),
//             border: OutlineInputBorder(),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class DatePickerTextfeild extends StatefulWidget {
//   const DatePickerTextfeild({super.key});

//   @override
//   State<DatePickerTextfeild> createState() => _DatePickerTextfeildState();
// }

// class _DatePickerTextfeildState extends State<DatePickerTextfeild> {
//   final TextEditingController _dateController = TextEditingController();

//   Future<void> _selectDate(BuildContext context) async {
//     DateTime? pickdate = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(1900),
//       lastDate: DateTime(2200),
//     );

//     if (pickdate!=null) {
//       String formateDate=DateFormat('yyyy-MM-dd').format(pickedDate);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }
