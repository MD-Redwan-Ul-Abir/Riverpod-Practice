/// Starter mock JSON payloads and in-memory read state for notices.
class MockNoticesData {
  MockNoticesData._();

  static final Set<String> inMemoryReadIds = {'notice-3'};

  static List<Map<String, dynamic>> get starterNoticesJson => [
    {
      'id': 'notice-1',
      'title': 'Final Exam Schedule Published',
      'body':
          'The Spring semester final examination routine has been published on the academic portal. Please verify your room assignments.',
      'category': 'academic',
      'isImportant': true,
      'publishedAt': '2026-12-15T09:00:00.000Z',
    },
    {
      'id': 'notice-2',
      'title': 'Campus Maintenance Window',
      'body':
          'Network and Wi-Fi services in Block B will undergo scheduled maintenance this Friday from 2:00 AM to 5:00 AM.',
      'category': 'general',
      'isImportant': false,
      'publishedAt': '2026-12-14T15:30:00.000Z',
    },
    {
      'id': 'notice-3',
      'title': 'Library Extended Hours',
      'body':
          'The central library will remain open until 11:00 PM throughout the exam preparation weeks.',
      'category': 'academic',
      'isImportant': false,
      'publishedAt': '2026-12-13T11:15:00.000Z',
    },
    {
      'id': 'notice-4',
      'title': 'Scholarship Renewal Deadline',
      'body':
          'Eligible students must submit renewal transcripts to the registrar office before December 22.',
      'category': 'important',
      'isImportant': true,
      'publishedAt': '2026-12-12T08:45:00.000Z',
    },
  ];
}
