import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

class TimelinePage extends StatelessWidget {
  final List<Artifact> artifacts = [
    Artifact(
      timelineDate: '2600 BCE',
      name: 'Indus Valley Civilization',
      description: "One of the world's oldest urban civilizations, noted for advanced town planning, trade, and iconic cities like Harappa and Mohenjo-Daro.",
    ),
    Artifact(
      timelineDate: '563 BCE',
      name: 'Birth of Gautama Buddha',
      description: 'Siddhartha Gautama, the Buddha, was born, whose teachings formed the foundation of Buddhism and spread across Asia.',
    ),
    Artifact(
      timelineDate: '322 BCE',
      name: 'Maurya Empire',
      description: 'Founded by Chandragupta Maurya, it reached its peak under Emperor Ashoka, who embraced and spread Buddhism.',
    ),
    Artifact(
      timelineDate: '319 CE',
      name: 'Gupta Empire',
      description: 'Known as the "Golden Age" of India, it saw advancements in mathematics, astronomy, literature, and arts.',
    ),
    Artifact(
      timelineDate: '1526 CE',
      name: 'Founding of the Mughal Empire',
      description: 'Established by Babur, it became known for cultural and architectural contributions like the Taj Mahal and Red Fort.',
    ),
    Artifact(
      timelineDate: '1857 CE',
      name: 'First War of Indian Independence',
      description: 'A large-scale rebellion against British rule, marking the beginning of the modern freedom struggle.',
    ),
    Artifact(
      timelineDate: '1947',
      name: 'Independence of India',
      description: 'India achieved freedom from British colonial rule, leading to the partition of India and Pakistan.',
    ),
    Artifact(
      timelineDate: '1950',
      name: 'Adoption of the Indian Constitution',
      description: 'India became a republic with the implementation of its Constitution, establishing a democratic framework.',
    ),
  ];

  TimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historical Timeline')),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            height: 200, // Set a fixed height for the timeline
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: artifacts.asMap().entries.map((entry) {
                int index = entry.key;
                Artifact artifact = entry.value;
                
                return SizedBox(
                  width: 200, // Fixed width for each timeline item
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text(artifact.name),
                          content: Text(artifact.description),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: TimelineTile(
                      axis: TimelineAxis.horizontal,
                      alignment: TimelineAlign.manual,
                      lineXY: 0.3,
                      isFirst: index == 0,
                      isLast: index == artifacts.length - 1,
                      indicatorStyle: IndicatorStyle(
                        width: 20,
                        color: Colors.blue,
                        padding: const EdgeInsets.all(6),
                      ),
                      beforeLineStyle: const LineStyle(
                        color: Colors.blue,
                        thickness: 3,
                      ),
                      endChild: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              artifact.timelineDate,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              artifact.name,
                              style: const TextStyle(fontSize: 12),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}

class Artifact {
  final String timelineDate;
  final String name;
  final String description;

  Artifact({
    required this.timelineDate,
    required this.name,
    required this.description,
  });
}