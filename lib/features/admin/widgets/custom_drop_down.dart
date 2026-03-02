import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class CustomDropDown extends StatelessWidget {
  final String? value;
  final String valid, hint;
  final List<DropdownMenuItem<String>>? items;
  final Function(dynamic v)? onChanged;
  const CustomDropDown({
    super.key,
    this.value,
    required this.valid,
    required this.hint,
    this.items,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: DropdownButtonFormField2(
        value: value,
        validator: (value) => value == null ? valid : null,
        items: items,
        onChanged: onChanged,
        isDense: true,
        iconStyleData: IconStyleData(
          icon: (Icon(Icons.arrow_forward_ios, size: 17)),
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(left: 6,),
          hint: (Text(hint, style: TextStyle(color: Colors.grey.shade800))),
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 0),
          ),
        ),
      ),
    );
  }
}
