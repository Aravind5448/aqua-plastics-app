class Changeover {
  String partName;
  String material;
  String color;
  String cavity;
  String changeTime;
  String partWeight;
  String runnerWeight;
  String overallWeight;

  Changeover({
    this.partName = '',
    this.material = '',
    this.color = '',
    this.cavity = '',
    this.changeTime = '',
    this.partWeight = '',
    this.runnerWeight = '',
    this.overallWeight = '',
  });

  factory Changeover.fromJson(Map<String, dynamic> json) => Changeover(
        partName: json['partName'] ?? '',
        material: json['material'] ?? '',
        color: json['color'] ?? '',
        cavity: json['cavity'] ?? '',
        changeTime: json['changeTime'] ?? '',
        partWeight: json['partWeight'] ?? '',
        runnerWeight: json['runnerWeight'] ?? '',
        overallWeight: json['overallWeight'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'partName': partName,
        'material': material,
        'color': color,
        'cavity': cavity,
        'changeTime': changeTime,
        'partWeight': partWeight,
        'runnerWeight': runnerWeight,
        'overallWeight': overallWeight,
      };
}

class CheckpointStatus {
  String checkpoint;
  String hour08;
  String hour09;
  String hour10;
  String hour11;
  String hour12;
  String hour13;
  String hour14;
  String hour15;
  String hour16;
  String hour17;
  String hour18;
  String hour19;
  String remarks;

  CheckpointStatus({
    required this.checkpoint,
    this.hour08 = '-',
    this.hour09 = '-',
    this.hour10 = '-',
    this.hour11 = '-',
    this.hour12 = '-',
    this.hour13 = '-',
    this.hour14 = '-',
    this.hour15 = '-',
    this.hour16 = '-',
    this.hour17 = '-',
    this.hour18 = '-',
    this.hour19 = '-',
    this.remarks = '',
  });

  factory CheckpointStatus.fromJson(Map<String, dynamic> json) =>
      CheckpointStatus(
        checkpoint: json['checkpoint'] ?? '',
        hour08: json['hour08'] ?? '-',
        hour09: json['hour09'] ?? '-',
        hour10: json['hour10'] ?? '-',
        hour11: json['hour11'] ?? '-',
        hour12: json['hour12'] ?? '-',
        hour13: json['hour13'] ?? '-',
        hour14: json['hour14'] ?? '-',
        hour15: json['hour15'] ?? '-',
        hour16: json['hour16'] ?? '-',
        hour17: json['hour17'] ?? '-',
        hour18: json['hour18'] ?? '-',
        hour19: json['hour19'] ?? '-',
        remarks: json['remarks'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'checkpoint': checkpoint,
        'hour08': hour08,
        'hour09': hour09,
        'hour10': hour10,
        'hour11': hour11,
        'hour12': hour12,
        'hour13': hour13,
        'hour14': hour14,
        'hour15': hour15,
        'hour16': hour16,
        'hour17': hour17,
        'hour18': hour18,
        'hour19': hour19,
        'remarks': remarks,
      };
}

class Inspection {
  String id;
  String machineId;
  String machineName;
  String date;
  String workerId;
  String workerName;
  String partName;
  String partNumber;
  String material;
  String color;
  String cavity;
  String partWeight;
  String runnerWeight;
  String overallWeight;
  String sampleSize;
  String status; // draft, submitted, reviewed
  String commonRemarks;
  int okCount;
  int naCount;
  bool paperclipReviewed;
  DateTime submittedAt;
  List<Changeover> changeovers;
  List<CheckpointStatus> checkpoints;

  Inspection({
    this.id = '',
    this.machineId = '',
    this.machineName = '',
    this.date = '',
    this.workerId = '',
    this.workerName = '',
    this.partName = '',
    this.partNumber = '',
    this.material = '',
    this.color = '',
    this.cavity = '',
    this.partWeight = '',
    this.runnerWeight = '',
    this.overallWeight = '',
    this.sampleSize = '',
    this.status = 'draft',
    this.commonRemarks = '',
    this.okCount = 0,
    this.naCount = 0,
    this.paperclipReviewed = false,
    DateTime? submittedAt,
    List<Changeover>? changeovers,
    List<CheckpointStatus>? checkpoints,
  })  : submittedAt = submittedAt ?? DateTime.now(),
        changeovers = changeovers ?? [],
        checkpoints = checkpoints ?? [];

  factory Inspection.fromJson(Map<String, dynamic> json) => Inspection(
        id: json['id'] ?? '',
        machineId: json['machineId'] ?? '',
        machineName: json['machineName'] ?? '',
        date: json['date'] ?? '',
        workerId: json['workerId'] ?? '',
        workerName: json['workerName'] ?? '',
        partName: json['partName'] ?? '',
        partNumber: json['partNumber'] ?? '',
        material: json['material'] ?? '',
        color: json['color'] ?? '',
        cavity: json['cavity'] ?? '',
        partWeight: json['partWeight'] ?? '',
        runnerWeight: json['runnerWeight'] ?? '',
        overallWeight: json['overallWeight'] ?? '',
        sampleSize: json['sampleSize'] ?? '',
        status: json['status'] ?? 'draft',
        commonRemarks: json['commonRemarks'] ?? '',
        okCount: json['okCount'] ?? 0,
        naCount: json['naCount'] ?? 0,
        paperclipReviewed: json['paperclipReviewed'] ?? false,
        submittedAt: json['submittedAt'] != null
            ? (json['submittedAt'] as dynamic).toDate()
            : DateTime.now(),
        changeovers: (json['changeovers'] as List<dynamic>?)
                ?.map((e) => Changeover.fromJson(e))
                .toList() ??
            [],
        checkpoints: (json['checkpoints'] as List<dynamic>?)
                ?.map((e) => CheckpointStatus.fromJson(e))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'machineId': machineId,
        'machineName': machineName,
        'date': date,
        'workerId': workerId,
        'workerName': workerName,
        'partName': partName,
        'partNumber': partNumber,
        'material': material,
        'color': color,
        'cavity': cavity,
        'partWeight': partWeight,
        'runnerWeight': runnerWeight,
        'overallWeight': overallWeight,
        'sampleSize': sampleSize,
        'status': status,
        'commonRemarks': commonRemarks,
        'okCount': okCount,
        'naCount': naCount,
        'paperclipReviewed': paperclipReviewed,
        'submittedAt': submittedAt,
        'changeovers': changeovers.map((e) => e.toJson()).toList(),
        'checkpoints': checkpoints.map((e) => e.toJson()).toList(),
      };

  static const List<String> checkpointNames = [
    'Short Fill',
    'Flash',
    'Oil Mark',
    'Sink Mark',
    'Streaks',
    'Contamination',
    'Flow Line',
    'Check Gate Point',
    'Over Cut',
    'Insert Broken',
    'Warpage',
    'Month Code',
    'Color Matching',
    'Assembly Fitment',
    'Burn Mark',
    'Any Other Defects',
    'Part Code',
  ];

  static const List<String> hours = [
    'hour08', 'hour09', 'hour10', 'hour11', 'hour12',
    'hour13', 'hour14', 'hour15', 'hour16', 'hour17',
    'hour18', 'hour19',
  ];

  static const List<String> hourLabels = [
    '08-09', '09-10', '10-11', '11-12', '12-01', '01-02',
    '02-03', '03-04', '04-05', '05-06', '06-07', '07-08',
  ];
}
