import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
    home: WorkshopScreen(),
    theme: ThemeData(
      colorSchemeSeed: Colors.indigo,
      useMaterial3: true,
    ),
  ),
);

/// WorkshopScreen: A StatelessWidget display workshop listings
/// No state needed — data is static and UI is purely presentational
class WorkshopScreen extends StatelessWidget {
  const WorkshopScreen({Key? key}) : super(key: key);

  /// Sample workshop data
  /// Each workshop contains: judul (title), tanggal (date), lokasi (location), kuota (quota)
  static final List<Map<String, String>> workshops = [
    {
      'judul': 'Workshop Flutter',
      'tanggal': '10 Juni 2026',
      'lokasi': 'Lab Komputer',
      'kuota': '30 Peserta',
    },
    {
      'judul': 'UI/UX Design',
      'tanggal': '12 Juni 2026',
      'lokasi': 'Aula Kampus',
      'kuota': '25 Peserta',
    },
    {
      'judul': 'Mobile Development',
      'tanggal': '15 Juni 2026',
      'lokasi': 'Ruang 101',
      'kuota': '20 Peserta',
    },
    {
      'judul': 'Data Science Fundamentals',
      'tanggal': '18 Juni 2026',
      'lokasi': 'Lab Statistik',
      'kuota': '15 Peserta',
    },
    {
      'judul': 'Cybersecurity Essentials',
      'tanggal': '22 Juni 2026',
      'lokasi': 'Ruang 202',
      'kuota': '18 Peserta',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// AppBar uses theme primary color (indigo) for visual consistency
      appBar: AppBar(
        title: const Text('Workshop'),
        centerTitle: true,
      ),
      /// ListView.builder: handles large dynamic lists without overflow errors
      /// Enables scrolling when content exceeds viewport height
      /// itemCount: ensures exactly N items are rendered
      /// itemBuilder: creates each workshop card on-demand (memory efficient)
      body: ListView.builder(
        itemCount: workshops.length,
        itemBuilder: (context, index) {
          final workshop = workshops[index];
          return _buildWorkshopCard(context, workshop);
        },
      ),
    );
  }

  /// _buildWorkshopCard: Constructs a single workshop item
  /// Returns: Card widget wrapping workshop details
  Widget _buildWorkshopCard(BuildContext context, Map<String, String> workshop) {
    return Card(
      /// Card: visual grouping — prevents workshop info from merging with others
      /// Creates clear boundaries between each workshop item
      /// Default white background; margin creates breathing room between cards
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Padding(
        /// Padding inside card: prevents text from touching card edges
        /// Consistent 14px inset on all sides ensures visual comfort
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Judul (Title): 17px bold black87
            /// TextStyle creates contrast — title must dominate visually
            /// Large size + bold weight + black color = visual hierarchy anchor
            /// NOT colorized (stays neutral black) to avoid color overload
            Text(
              workshop['judul']!,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            /// SizedBox(height: 4): micro-spacing between title and date
            /// Tight spacing emphasizes title-date relationship
            const SizedBox(height: 4),

            /// Tanggal (Date): 13px normal grey[700]
            /// Smaller size + grey color ensures date recedes (doesn't compete with title)
            /// grey[700] is dark enough for legibility, light enough for hierarchy
            /// TextStyle enforces visual hierarchy rules
            Text(
              workshop['tanggal']!,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: Colors.grey[700],
              ),
            ),
            /// SizedBox(height: 4): micro-spacing between date and location
            const SizedBox(height: 4),

            /// Lokasi (Location): 13px normal grey[700]
            /// Same styling as date — maintains consistent detail hierarchy
            /// NOT colorized (grey only) to avoid color overload rule
            Text(
              workshop['lokasi']!,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: Colors.grey[700],
              ),
            ),
            /// SizedBox(height: 10): larger spacing before action row
            /// Separates descriptive content from interactive elements
            const SizedBox(height: 10),

            /// Bottom Row: Kuota (quota) text + Daftar (register) button
            /// Horizontal layout groups quota info and action together
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Kuota (Quota): 13px w500 grey[800]
                /// Medium weight + darker grey emphasizes it as important detail
                /// fontWeight.w500 (semi-bold) lifts quota above other details
                /// Still grey to maintain hierarchy — title is still dominant
                Text(
                  workshop['kuota']!,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[800],
                  ),
                ),

                /// ElevatedButton: primary action CTA with visual emphasis
                /// Raised appearance + primary color (indigo) creates clear hierarchy
                /// Only interactive element colored — draws user eye to action
                /// onPressed: shows SnackBar confirmation message
                /// Behavior rule: display success feedback when user registers
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Berhasil mendaftar: ${workshop['judul']}!',
                        ),
                      ),
                    );
                  },
                  child: const Text('Daftar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
