class BookingDetailsModel {
  final int id;
  final String serviceName;
  final String serviceDate;
  final String serviceTime;
  final String serviceIcon;
  final String? image;
  final String? serviceVariantName;
  final int? mileage;
  final String? notes;
  final bool isRated;
  final BookingTimeline timeline;

  BookingDetailsModel({
    required this.id,
    required this.serviceName,
    required this.serviceDate,
    required this.serviceTime,
    required this.serviceIcon,
    this.image,
    this.serviceVariantName,
    this.mileage,
    this.notes,
    required this.isRated,
    required this.timeline,
  });

  factory BookingDetailsModel.fromJson(Map<String, dynamic> json) {
    return BookingDetailsModel(
      id: json['id'] as int,
      serviceName: json['service_name'] as String,
      serviceDate: json['service_date'] as String,
      serviceTime: json['service_time'] as String,
      serviceIcon: json['service_icon'] as String,
      image: json['image'] as String?,
      serviceVariantName: json['service_variant_name'] as String?,
      mileage: json['mileage'] as int?,
      notes: json['notes'] as String?,
      isRated: json['is_rated'] as bool,
      timeline: BookingTimeline.fromJson(
        json['timeline'] as Map<String, dynamic>,
      ),
    );
  }

  factory BookingDetailsModel.dummy() {
    return BookingDetailsModel(
      id: 1,
      serviceName: '',
      serviceDate: '',
      serviceTime: '',
      serviceIcon: '',
      image: null,
      serviceVariantName: null,
      mileage: null,
      notes: null,
      isRated: false,
      timeline: BookingTimeline.dummy(),
    );
  }
}

class BookingTimeline {
  final BookingStep requestStep;
  final BookingStep assignStep;
  final BookingStep onTheWayStep;
  final BookingStep arrivalStep;
  final BookingStep completedStep;

  BookingTimeline({
    required this.requestStep,
    required this.assignStep,
    required this.onTheWayStep,
    required this.arrivalStep,
    required this.completedStep,
  });

  factory BookingTimeline.fromJson(Map<String, dynamic> json) {
    return BookingTimeline(
      requestStep: BookingStep.fromJson(
        json['request_step'] as Map<String, dynamic>,
      ),
      assignStep: BookingStep.fromJson(
        json['assign_step'] as Map<String, dynamic>,
      ),
      onTheWayStep: BookingStep.fromJson(
        json['on_the_way_step'] as Map<String, dynamic>,
      ),
      arrivalStep: BookingStep.fromJson(
        json['arrival_step'] as Map<String, dynamic>,
      ),
      completedStep: BookingStep.fromJson(
        json['completed_step'] as Map<String, dynamic>,
      ),
    );
  }

  factory BookingTimeline.dummy() {
    return BookingTimeline(
      requestStep: BookingStep.dummy(),
      assignStep: BookingStep.dummy(),
      onTheWayStep: BookingStep.dummy(),
      arrivalStep: BookingStep.dummy(),
      completedStep: BookingStep.dummy(),
    );
  }
}

class BookingStep {
  final String? date;
  final String? time;
  final bool isCompleted;

  BookingStep({this.date, this.time, required this.isCompleted});

  factory BookingStep.fromJson(Map<String, dynamic> json) {
    return BookingStep(
      date: json['date'] as String?,
      time: json['time'] as String?,
      isCompleted: json['is_completed'] as bool,
    );
  }

  factory BookingStep.dummy() {
    return BookingStep(date: null, time: null, isCompleted: false);
  }
}
