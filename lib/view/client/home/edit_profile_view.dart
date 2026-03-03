// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:yuno/constants/app_icons.dart';

// class EditProfileView extends StatelessWidget {
//   const EditProfileView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
// Row(
//   mainAxisAlignment: MainAxisAlignment.start,
//   spacing: 10,
//   children: [
//     SvgPicture.asset(AppIcons.back, width: 24, height: 24),
//     Text(
//       'Edit Profile',
//       style: TextStyle(
//         color: Colors.black,
//         fontSize: 25,
//         fontFamily: 'Inter',
//         fontWeight: FontWeight.w600,
//         letterSpacing: -1.25,
//       ),
//     ),
//   ],
// ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yuno/core/constants/app_icons.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/widgets/button.dart';
import 'package:yuno/widgets/dropdown.dart';
import 'package:yuno/widgets/multi_select_chip_field.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final TextEditingController _dateController = TextEditingController();
  List<String> preferences = [];
  List<String> interests = [];
  String? selectedEthnicity;

  final preferenceOptions = ["Night Owl", "Social Drinker", "Chill Vibes"];
  final List<String> ethnicities = [
    'White / Caucasian',
    'Black / African descent',
    'Hispanic / Latino',
    'Asian',
    'Middle Eastern',
    'Indigenous / Native',
    'Mixed Race',
    'Prefer not to say',
  ];
  final interestOptions = [
    "Live Music",
    "Stand-up Comedy",
    "Vegan Cuisine",
    "Rooftop Lounges",
  ];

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
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              spacing: 5,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  spacing: 10,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: SvgPicture.asset(
                        AppIcons.back,
                        width: 24,
                        height: 24,
                      ),
                    ),
                    Text(
                      'Edit Profile',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1.25,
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
                CustomDropDown<String>(
                  hint: "Select race/ethnicity",
                  value: selectedEthnicity,
                  items: ethnicities
                      .map(
                        (orientation) => DropdownMenuItem<String>(
                          value: orientation,
                          child: Text(orientation),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedEthnicity = value;
                    });
                  },
                ),

                MultiSelectChipField(
                  title: "Select preferences",
                  selectedItems: preferences,
                  onTap: () {
                    showMultiSelectSheet(
                      context: context,
                      options: preferenceOptions,
                      selectedItems: preferences,
                      onApply: (values) {
                        setState(() => preferences = values);
                      },
                    );
                  },
                  onRemove: (item) {
                    setState(() => preferences.remove(item));
                  },
                ),

                const SizedBox(height: 16),

                MultiSelectChipField(
                  title: "Select interests",
                  selectedItems: interests,
                  onTap: () {
                    showMultiSelectSheet(
                      context: context,
                      options: interestOptions,
                      selectedItems: interests,
                      onApply: (values) {
                        setState(() => interests = values);
                      },
                    );
                  },
                  onRemove: (item) {
                    setState(() => interests.remove(item));
                  },
                ),
                Button(
                  label: "Save",
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 5),

                // Your existing UI components go here
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void showMultiSelectSheet({
  required BuildContext context,
  required List<String> options,
  required List<String> selectedItems,
  required Function(List<String>) onApply,
}) {
  List<String> tempSelected = List.from(selectedItems);

  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Select", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 16),

                Wrap(
                  spacing: 8,
                  children: options.map((item) {
                    final isSelected = tempSelected.contains(item);

                    return FilterChip(
                      label: Text(item),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          selected
                              ? tempSelected.add(item)
                              : tempSelected.remove(item);
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    onApply(tempSelected);
                    Navigator.pop(context);
                  },
                  child: Text("Apply"),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
