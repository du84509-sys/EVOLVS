abstract final class ProfileOptions {
  // AVAILABLE ROLES

  static const roles = [
    'Student',
    'Builder',
    'Creator',
    'Developer',
    'Designer',
    'Entrepreneur',
    'Researcher',
    'Professional',
    'Freelancer',
    'Educator',
    'Artist',
    'Explorer',
    'Other',
  ];

  // AGE RANGES

  static const ageRanges = ['Under 18', '18-24', '25-34', '35-44', '45+'];

  // SKILL CATEGORIES

  static const skillCategories = <String, List<String>>{
    'TECHNOLOGY': [
      'Python',
      'JavaScript',
      'AI/ML',
      'Flutter',
      'React',
      'Cloud Computing',
      'Cybersecurity',
      'Data Science',
    ],
    'DESIGN & CREATIVE': [
      'UI/UX',
      'Graphic Design',
      'Figma',
      '3D Modeling',
      'Video Editing',
      'Motion Graphics',
      'Illustration',
    ],
    'MEDIA & CONTENT': [
      'Photography',
      'Copywriting',
      'Podcasting',
      'Scriptwriting',
      'Content Strategy',
      'Journalism',
    ],
    'BUSINESS & ENTREPRENEURSHIP': [
      'Startup Strategy',
      'Marketing',
      'Sales',
      'Product Management',
      'Leadership',
      'Networking',
    ],
    'FINANCE & ECONOMICS': [
      'Investing',
      'Crypto & Web3',
      'Personal Finance',
      'Trading',
      'Economics',
      'Accounting',
    ],
    'SCIENCE & RESEARCH': [
      'Physics',
      'Biology',
      'Neuroscience',
      'Psychology',
      'Astronomy',
      'Chemistry',
    ],
    'THINKING & INTELLECTUAL': [
      'Philosophy',
      'Logic',
      'Critical Thinking',
      'Speed Reading',
      'Memory Techniques',
    ],
    'COMMUNICATION': [
      'Public Speaking',
      'Negotiation',
      'Storytelling',
      'Active Listening',
      'Languages',
    ],
  };
}
