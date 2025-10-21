// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ArchitectureModel _$ArchitectureModelFromJson(Map<String, dynamic> json) =>
    ArchitectureModel(
      layers: (json['layers'] as List<dynamic>)
          .map((e) => LayerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      dataFlow: json['dataFlow'] as String,
      keyDecisions: (json['keyDecisions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ArchitectureModelToJson(ArchitectureModel instance) =>
    <String, dynamic>{
      'layers': instance.layers,
      'dataFlow': instance.dataFlow,
      'keyDecisions': instance.keyDecisions,
    };

LayerModel _$LayerModelFromJson(Map<String, dynamic> json) => LayerModel(
  name: json['name'] as String,
  description: json['description'] as String,
  technologies: (json['technologies'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$LayerModelToJson(LayerModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'technologies': instance.technologies,
    };

ModuleModel _$ModuleModelFromJson(Map<String, dynamic> json) => ModuleModel(
  name: json['name'] as String,
  description: json['description'] as String,
  features: (json['features'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  dependencies: (json['dependencies'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$ModuleModelToJson(ModuleModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'features': instance.features,
      'dependencies': instance.dependencies,
    };

RoadmapStepModel _$RoadmapStepModelFromJson(Map<String, dynamic> json) =>
    RoadmapStepModel(
      phase: json['phase'] as String,
      duration: json['duration'] as String,
      tasks: (json['tasks'] as List<dynamic>).map((e) => e as String).toList(),
      deliverables: (json['deliverables'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$RoadmapStepModelToJson(RoadmapStepModel instance) =>
    <String, dynamic>{
      'phase': instance.phase,
      'duration': instance.duration,
      'tasks': instance.tasks,
      'deliverables': instance.deliverables,
    };

ProjectPlanModel _$ProjectPlanModelFromJson(Map<String, dynamic> json) =>
    ProjectPlanModel(
      projectName: json['projectName'] as String,
      description: json['description'] as String,
      architecture: ArchitectureModel.fromJson(
        json['architecture'] as Map<String, dynamic>,
      ),
      modules: (json['modules'] as List<dynamic>)
          .map((e) => ModuleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      roadmap: (json['roadmap'] as List<dynamic>)
          .map((e) => RoadmapStepModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      techStack: (json['techStack'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      estimatedTimeline: json['estimatedTimeline'] as String,
    );

Map<String, dynamic> _$ProjectPlanModelToJson(ProjectPlanModel instance) =>
    <String, dynamic>{
      'projectName': instance.projectName,
      'description': instance.description,
      'architecture': instance.architecture,
      'modules': instance.modules,
      'roadmap': instance.roadmap,
      'techStack': instance.techStack,
      'estimatedTimeline': instance.estimatedTimeline,
    };
