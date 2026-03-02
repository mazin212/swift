import 'package:auto_swift_1/core/components/custom_button.dart';
import 'package:auto_swift_1/core/components/custom_container.dart';
import 'package:auto_swift_1/core/components/custom_text_field.dart';
import 'package:auto_swift_1/features/admin/widgets/custom_drop_down.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AdminPageView extends StatefulWidget {
  const AdminPageView({super.key});

  @override
  State<AdminPageView> createState() => _AdminPageViewState();
}

class _AdminPageViewState extends State<AdminPageView> {
  final TextEditingController _model = TextEditingController();
  final TextEditingController _price = TextEditingController();
  final TextEditingController _engine = TextEditingController();
  final TextEditingController _speed = TextEditingController();
  final TextEditingController _seats = TextEditingController();

  List<String> availableColors = ['Black', 'Red', 'Blue'];
  List<String> brand = ['BMW', 'Lamborghini', 'Audi'];
  String? selectedBrand;

  @override
  void dispose() {
    _model.dispose();
    _price.dispose();
    _engine.dispose();
    _speed.dispose();
    _seats.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: AppBar(
        title: Text('Admin Page'),
        centerTitle: true,
        backgroundColor: Colors.grey[400],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomContainer(
                  width: 40,
                  height: 40,
                  radius: 60,
                  color: Colors.blue,
                ),
                Icon(CupertinoIcons.share_up),
              ],
            ),

            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _engine,
                    hint: 'Car Engine',
                    type: TextInputType.text,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: CustomTextField(
                    controller: _speed,
                    hint: 'Car Speed',
                    type: TextInputType.number,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: CustomTextField(
                    controller: _seats,
                    hint: 'Seats Number',
                    type: TextInputType.number,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),

            /// car details
            CustomTextField(
              controller: _model,
              hint: 'Car Model',
              type: TextInputType.text,
            ),
            SizedBox(height: 20),
            CustomTextField(
              controller: _price,
              hint: 'Car Price',
              type: TextInputType.number,
            ),
            SizedBox(height: 20),
            CustomDropDown(
              value: selectedBrand,
              valid: 'please select at least one item',
              hint: 'Choose Car Brand',
              items: brand
                  .map(
                    (brand) =>
                        DropdownMenuItem(value: brand, child: Text(brand)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedBrand = value as String;
                });
              },
            ),
            SizedBox(height: 20),
            CustomButton(
              width: double.infinity,
              height: 40,
              color: Colors.black87,
              radius: 20,
              onTap: () {
                setState(() {
                  
                });
              },
              child: Center(
                child: Text(
                  'Add Car',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
