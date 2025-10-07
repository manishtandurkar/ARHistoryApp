import 'package:flutter/material.dart';

class ArtifactListPage extends StatelessWidget {
final List<Map<String, String>> artifacts = [
  {
    'name': 'Harappan Seals',
    'description': 'Small, engraved stone seals from the Indus Valley Civilization (2600 - 1900 BCE). They feature inscriptions in an undeciphered script and images of animals, used for trade and administrative purposes.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/2/2f/Shiva_Pashupati.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Pashupati_seal'
  },
  {
    'name': 'Dancing Girl Statue',
    'description': 'The Terracotta Army is a collection of over 8,000 life-sized clay statues of soldiers, horses, and chariots, buried with China\'s first emperor, Qin Shi Huang, to protect him in the afterlife. Discovered in 1974 in Xi\'an, China, this army is one of the most significant archaeological discoveries of the 20th century, providing immense insight into ancient Chinese art, culture, and military organization.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/0/0b/Dancing_girl_of_Mohenjo-daro.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Dancing_Girl_(prehistoric_sculpture)'
  },
  {
    'name': 'The Iron Pillar of Delhi',
    'description': 'A 7-meter tall pillar from the Gupta period (4th century CE), renowned for its rust-resistant composition. It stands as a testament to ancient Indian metallurgy and engineering.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/3/3f/QtubIronPillar.JPG',
    'wikiLink': 'https://en.wikipedia.org/wiki/Iron_pillar_of_Delhi'
  },
  {
    'name': 'Ashokan Pillars',
    'description': 'Stone pillars erected by Emperor Ashoka in the 3rd century BCE, inscribed with edicts promoting dharma (moral law). These artifacts highlight Mauryan-era craftsmanship and ethical governance.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/f/fe/Ashoka_pillar_at_Vaishali%2C_Bihar%2C_India.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Pillars_of_Ashoka'
  },
  {
    'name': 'Chola Bronzes',
    'description': 'Intricate bronze sculptures from the Chola Dynasty (9th - 13th centuries CE), often depicting Hindu deities like Shiva as Nataraja. They exemplify India\'s mastery in metal casting.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/en/9/94/Chola_bronze_Darasuram.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Chola_art_and_architecture'
  },
  {
    'name': 'The Elephanta Caves Sculptures',
    'description': 'Carved sculptures in caves near Mumbai, dating back to the 6th - 7th century CE. The famous "Trimurti" statue of Lord Shiva is a highlight of Indian rock-cut art.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/d/d9/Elephanta_Caves_Trimurti.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Elephanta_Caves'
  },
  {
    'name': 'Ajanta and Ellora Paintings',
    'description': 'Murals from the 2nd century BCE to the 5th century CE that depict scenes from Buddha\'s life and Jataka tales. They are celebrated for their vibrant colors and intricate details.',
    'imageUrl': 'https://deliciouslydirectionless.com/wp-content/uploads/2023/02/Ajanta-Cave-1-cover-225x300.jpeg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Ajanta_Caves'
  },
  {
    'name': 'Coins of Ancient India',
    'description': 'Coins from kingdoms like the Mauryas, Guptas, and Kushanas, bearing inscriptions, symbols, and portraits. These coins are key to understanding ancient trade and governance.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/7/75/Hoard_of_mostly_Mauryan_coins.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Coinage_of_India'
  },
  {
    'name': 'The Sanchi Stupa',
    'description': 'A massive Buddhist structure built by Ashoka in the 3rd century BCE. It contains intricate gateways (toranas) adorned with carvings illustrating Buddhist stories.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/1/12/East_Gateway_-_Stupa_1_-_Sanchi_Hill_2013-02-21_4398.JPG',
    'wikiLink': 'https://en.wikipedia.org/wiki/Sanchi'
  },
  {
    'name': 'The Koh-i-Noor Diamond',
    'description': 'A legendary diamond that originated in India and was passed through various dynasties. It reflects the historical significance of Indian gem trade.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/0/0b/Replica_of_the_Koh-i-Noor_%28cropped%29.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Koh-i-Noor'
  },
  {
    'name': 'The Nataraja of Chidambaram',
    'description': 'A famous bronze statue of Shiva as the cosmic dancer, symbolizing the cycle of creation and destruction. It represents spiritual philosophy and exquisite craftsmanship.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/4/44/Le_temple_de_Shiva_Nataraja_%28Chidambaram%2C_Inde%29_%2814037020332%29.jpg',
    'wikiLink': 'https://en.wikipedia.org/wiki/Nataraja_Temple,_Chidambaram'
  },
  {
    'name': 'Hoysala Temples Sculptures',
    'description': 'Ornately carved soapstone sculptures from 12th-century temples in Karnataka. These depict gods, goddesses, and daily life scenes in exquisite detail.',
    'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/0/0d/Hoysaleshwara_temple_in_Monsoon.JPG',
    'wikiLink': 'https://en.wikipedia.org/wiki/Hoysaleswara_Temple'
  }
];

  ArtifactListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Artifacts')),
      body: ListView.builder(
        itemCount: artifacts.length,
        itemBuilder: (context, index) {
          final artifact = artifacts[index];
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 5,
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(artifact['imageUrl']!),
                radius: 30,
              ),
              title: Text(artifact['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(
                artifact['description']!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ArtifactDetailPage(artifact: artifact),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ArtifactDetailPage extends StatelessWidget {
  final Map<String, String> artifact;

  const ArtifactDetailPage({super.key, required this.artifact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(artifact['name']!)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                artifact['imageUrl']!,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              artifact['name']!,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              artifact['description']!,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
