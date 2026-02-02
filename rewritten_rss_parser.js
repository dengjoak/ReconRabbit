// ========================================
// REWRITTEN RSS PARSER CODE
// ========================================

// Get RSS data
const rssData = $input.first()?.json?.data;
if (!rssData || typeof rssData !== 'string') {
  console.error('❌ No RSS data received');
  return [];
}

// Helper function to extract text between XML tags
function extractXmlContent(xml, tagName) {
  const startTag = `<${tagName}>`;
  const endTag = `</${tagName}>`;
  
  const startIndex = xml.indexOf(startTag);
  if (startIndex === -1) return '';
  
  const contentStart = startIndex + startTag.length;
  const endIndex = xml.indexOf(endTag, contentStart);
  if (endIndex === -1) return '';
  
  return xml.substring(contentStart, endIndex).trim();
}

// Helper function to extract all item blocks from RSS
function extractItemBlocks(xml) {
  const items = [];
  let startIndex = 0;
  
  while (true) {
    const itemStart = xml.indexOf('<item>', startIndex);
    if (itemStart === -1) break;
    
    const itemEnd = xml.indexOf('</item>', itemStart);
    if (itemEnd === -1) break;
    
    const itemContent = xml.substring(itemStart + 6, itemEnd);
    items.push(itemContent);
    startIndex = itemEnd + 7;
  }
  
  return items;
}

// Helper function to clean HTML content
function cleanHtmlContent(content) {
  return content
    .replace(/<!\[CDATA\[/g, '')
    .replace(/\]\]>/g, '')
    .replace(/<[^>]*>/g, '')
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .trim();
}

// Helper function to generate tags from content
function generateTags(title, content) {
  const allText = (title + ' ' + content).toLowerCase();
  const keywords = [
    'vulnerability', 'malware', 'security', 'hack', 'cyber', 'attack', 
    'patch', 'windows', 'linux', 'android', 'ios', 'microsoft', 
    'google', 'apple', 'cve', 'threat', 'breach', 'exploit', 
    'critical', 'zero-day', 'ransomware', 'phishing', 'firewall'
  ];
  
  return keywords
    .filter(keyword => allText.includes(keyword))
    .slice(0, 5); // Limit to 5 tags
}

// Helper function to calculate read time
function calculateReadTime(content) {
  const wordCount = content.split(/\s+/).length;
  return Math.max(1, Math.ceil(wordCount / 200)); // 200 words per minute
}

// Helper function to parse date safely
function parseDate(dateString) {
  try {
    const date = new Date(dateString);
    return isNaN(date.getTime()) ? new Date().toISOString() : date.toISOString();
  } catch (error) {
    console.warn(`⚠️  Failed to parse date: ${dateString}`);
    return new Date().toISOString();
  }
}

// Main parsing logic
const itemBlocks = extractItemBlocks(rssData);
const articles = [];

console.log(`📰 Processing ${itemBlocks.length} articles from RSS feed`);

for (let i = 0; i < itemBlocks.length; i++) {
  try {
    const itemXml = itemBlocks[i];
    
    // Extract basic article data
    const title = extractXmlContent(itemXml, 'title') || 'Untitled';
    const description = extractXmlContent(itemXml, 'description') || '';
    const link = extractXmlContent(itemXml, 'link') || '';
    const pubDate = extractXmlContent(itemXml, 'pubDate') || new Date().toISOString();
    const author = extractXmlContent(itemXml, 'author') || 'The Hacker News';
    
    // Skip if no link (invalid article)
    if (!link) {
      console.warn(`⚠️  Skipping article without link: ${title}`);
      continue;
    }
    
    // Clean and process content
    let content = cleanHtmlContent(description);
    
    // Limit content length for better performance
    if (content.length > 500) {
      content = content.substring(0, 500) + '...';
    }
    
    // Generate metadata
    const tags = generateTags(title, content);
    const readTime = calculateReadTime(content);
    const publishedAt = parseDate(pubDate);
    
    // Create article object
    const article = {
      title: title,
      content: content,
      source_url: link,
      source: 'TheHackersNews',
      published_at: publishedAt,
      tags: tags,
      author: author,
      category: 'cybersecurity',
      read_time: readTime
    };
    
    articles.push(article);
    
  } catch (error) {
    console.error(`❌ Error processing article ${i + 1}:`, error.message);
  }
}

console.log(`✅ Successfully processed ${articles.length} articles`);

// Return articles in n8n format
return articles.map(article => ({ json: article }));
