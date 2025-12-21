import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/add_new_car_view_body.dart';
import 'package:flutter/material.dart';

class AddNewCarView extends StatelessWidget {
  const AddNewCarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "add_new_car"),
      body: AddNewCarViewBody(),
    );
  }
}