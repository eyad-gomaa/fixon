import 'package:fixon/core/widgets/custom_app_bar.dart';
import 'package:fixon/features/client/cars/presentation/view/widgets/car_details_view_body.dart';
import 'package:flutter/material.dart';

class CarDetailsView extends StatelessWidget {
  const CarDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "car_details"),
      body: CarDetailsViewBody(),
      
    );
  }
}