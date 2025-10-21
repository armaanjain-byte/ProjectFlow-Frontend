import 'package:flutter/material.dart';
import '../../models/project_plan.dart';

class PlanViewerScreen extends StatelessWidget {
  final ProjectPlanModel plan;

  const PlanViewerScreen({Key? key, required this.plan}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Plan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              plan.projectName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              plan.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            _buildSection(context, 'Tech Stack', plan.techStack),
            const SizedBox(height: 16),
            _buildEstimatedTimeline(context),
            const SizedBox(height: 24),
            _buildArchitecture(context),
            const SizedBox(height: 24),
            _buildModules(context),
            const SizedBox(height: 24),
            _buildRoadmap(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 4),
              child: Text('• $item'),
            )),
      ],
    );
  }

  Widget _buildEstimatedTimeline(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Estimated Timeline',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(plan.estimatedTimeline),
      ],
    );
  }

  Widget _buildArchitecture(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Architecture',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Text(
          'Data Flow',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Text(plan.architecture.dataFlow),
        const SizedBox(height: 12),
        Text(
          'Layers',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ...plan.architecture.layers.map((layer) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      layer.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(layer.description),
                    if (layer.technologies != null &&
                        layer.technologies!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 4,
                        children: layer.technologies!
                            .map((tech) => Chip(
                                  label: Text(tech),
                                  labelStyle: const TextStyle(fontSize: 12),
                                ))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildModules(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        ...plan.modules.map((module) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(module.description),
                    if (module.features != null && module.features!.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      const Text(
                        'Features:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      ...module.features!
                          .map((feature) => Text('  • $feature')),
                    ],
                  ],
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildRoadmap(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Roadmap',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        ...plan.roadmap.asMap().entries.map((entry) {
          final step = entry.value;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        child: Text('${entry.key + 1}'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          step.phase,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        step.duration,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Tasks:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  ...step.tasks.map((task) => Text('  • $task')),
                  if (step.deliverables != null &&
                      step.deliverables!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'Deliverables:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    ...step.deliverables!
                        .map((deliverable) => Text('  • $deliverable')),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}