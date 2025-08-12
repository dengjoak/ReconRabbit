-- Seed data for ReconRabbit app
INSERT INTO articles (title, content, image_url, author, category, tags, read_time, likes_count, bookmarks_count) VALUES
(
    'Zero-Day Exploit Discovered in Popular VPN Software',
    'Security researchers have identified a critical zero-day vulnerability in a widely-used VPN application that could allow attackers to execute arbitrary code on affected systems. The vulnerability affects versions 2.1.0 through 2.3.4 and has been assigned CVE-2024-XXXX. Users are advised to update immediately or disable the service until a patch is available.',
    'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800&h=600&fit=crop',
    'Dr. Sarah Chen',
    'Vulnerabilities',
    ARRAY['zero-day', 'vpn', 'critical', 'patch'],
    8,
    45,
    12
),
(
    'AI-Powered Threat Detection: The Future of Cybersecurity',
    'Machine learning algorithms are revolutionizing how organizations detect and respond to cyber threats. This comprehensive analysis explores the latest developments in AI-driven security tools, their effectiveness, and the challenges of implementing automated threat detection systems.',
    'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800&h=600&fit=crop',
    'Marcus Rodriguez',
    'AI & ML',
    ARRAY['artificial-intelligence', 'machine-learning', 'threat-detection', 'automation'],
    12,
    89,
    34
),
(
    'Ransomware Attack Costs Healthcare Provider $50 Million',
    'A major healthcare network fell victim to a sophisticated ransomware attack, resulting in system downtime, data encryption, and a $50 million ransom demand. The incident highlights the critical importance of robust backup strategies and incident response planning.',
    'https://images.unsplash.com/photo-1576091160399-112c8f0d18f9?w=800&h=600&fit=crop',
    'Jennifer Walsh',
    'Incident Response',
    ARRAY['ransomware', 'healthcare', 'incident-response', 'backup'],
    6,
    156,
    67
),
(
    'New Privacy Laws Impact Global Data Protection Strategies',
    'Recent legislative changes in the EU, California, and other jurisdictions are forcing organizations to rethink their data protection and privacy strategies. This analysis covers compliance requirements, implementation challenges, and best practices for adapting to the new regulatory landscape.',
    'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=800&h=600&fit=crop',
    'Alex Thompson',
    'Privacy & Compliance',
    ARRAY['privacy', 'compliance', 'gdpr', 'ccpa', 'data-protection'],
    10,
    78,
    29
),
(
    'Supply Chain Security: Lessons from Recent Breaches',
    'The SolarWinds and Kaseya incidents have exposed critical vulnerabilities in software supply chains. This deep dive examines the attack vectors, detection methods, and strategies for building more resilient supply chain security frameworks.',
    'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=800&h=600&fit=crop',
    'Dr. Elena Petrova',
    'Supply Chain',
    ARRAY['supply-chain', 'solarwinds', 'kaseya', 'resilience', 'vulnerability'],
    15,
    203,
    89
),
(
    'Quantum Computing: Threat to Current Encryption Standards',
    'As quantum computing advances, current cryptographic algorithms face unprecedented challenges. This article explores the timeline for quantum threats, post-quantum cryptography solutions, and the race to develop quantum-resistant encryption methods.',
    'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=800&h=600&fit=crop',
    'Dr. Michael Chang',
    'Cryptography',
    ARRAY['quantum-computing', 'cryptography', 'post-quantum', 'encryption', 'security'],
    18,
    134,
    56
),
(
    'Social Engineering: The Human Factor in Cybersecurity',
    'Despite advances in technical security controls, social engineering remains one of the most effective attack vectors. This comprehensive guide covers common social engineering techniques, psychological principles, and strategies for building human firewalls.',
    'https://images.unsplash.com/photo-1551434678-e076c223a5ab?w=800&h=600&fit=crop',
    'Lisa Park',
    'Social Engineering',
    ARRAY['social-engineering', 'phishing', 'human-factor', 'awareness', 'training'],
    9,
    67,
    23
),
(
    'Cloud Security: Shared Responsibility Model Deep Dive',
    'Understanding the shared responsibility model is crucial for securing cloud environments. This article breaks down security responsibilities between cloud providers and customers, common misconfigurations, and best practices for cloud security.',
    'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800&h=600&fit=crop',
    'David Kim',
    'Cloud Security',
    ARRAY['cloud-security', 'aws', 'azure', 'gcp', 'shared-responsibility', 'misconfiguration'],
    11,
    92,
    41
);
