import 'package:json_annotation/json_annotation.dart';

part 'project_plan.g.dart';  

@JsonSerializable()
class ArchitectureModel {
  final List<LayerModel> layers;
  final String dataFlow;
  final List<String>? keyDecisions;

  ArchitectureModel({
    required this.layers,
    required this.dataFlow,
    this.keyDecisions,
  });

  factory ArchitectureModel.fromJson(Map<String, dynamic> json) =>
      _$ArchitectureModelFromJson(json);

  Map<String, dynamic> toJson() => _$ArchitectureModelToJson(this);
}

@JsonSerializable()
class LayerModel {
  final String name;
  final String description;
  final List<String>? technologies;

  LayerModel({
    required this.name,
    required this.description,
    this.technologies,
  });

  factory LayerModel.fromJson(Map<String, dynamic> json) =>
      _$LayerModelFromJson(json);

  Map<String, dynamic> toJson() => _$LayerModelToJson(this);
}

@JsonSerializable()
class ModuleModel {
  final String name;
  final String description;
  final List<String>? features;
  final List<String>? dependencies;

  ModuleModel({
    required this.name,
    required this.description,
    this.features,
    this.dependencies,
  });

  factory ModuleModel.fromJson(Map<String, dynamic> json) =>
      _$ModuleModelFromJson(json);

  Map<String, dynamic> toJson() => _$ModuleModelToJson(this);
}

@JsonSerializable()
class RoadmapStepModel {
  final String phase;
  final String duration;
  final List<String> tasks;
  final List<String>? deliverables;

  RoadmapStepModel({
    required this.phase,
    required this.duration,
    required this.tasks,
    this.deliverables,
  });

  factory RoadmapStepModel.fromJson(Map<String, dynamic> json) =>
      _$RoadmapStepModelFromJson(json);

  Map<String, dynamic> toJson() => _$RoadmapStepModelToJson(this);
}

@JsonSerializable()
class ProjectPlanModel {
  final String projectName;
  final String description;
  final ArchitectureModel architecture;
  final List<ModuleModel> modules;
  final List<RoadmapStepModel> roadmap;
  final List<String> techStack;
  final String estimatedTimeline;

  ProjectPlanModel({
    required this.projectName,
    required this.description,
    required this.architecture,
    required this.modules,
    required this.roadmap,
    required this.techStack,
    required this.estimatedTimeline,
  });

  factory ProjectPlanModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectPlanModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProjectPlanModelToJson(this);
}
