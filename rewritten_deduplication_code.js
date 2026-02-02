// ========================================
// REWRITTEN DEDUPLICATION CODE
// ========================================

// Get input data
const inputs = $input.all();
const existingArticlesData = inputs[0]?.json || [];
const newArticlesData = inputs.slice(1);

// Helper function to safely extract URLs
function extractUrls(articles) {
  if (!Array.isArray(articles)) {
    return articles?.link ? [articles.link] : [];
  }
  return articles
    .map(article => article?.link)
    .filter(url => url && typeof url === 'string');
}

// Helper function to safely extract article data
function extractArticleData(article) {
  return article?.json || article;
}

// Extract existing URLs
const existingUrls = new Set(extractUrls(existingArticlesData));

// Filter new articles to remove duplicates
const uniqueNewArticles = newArticlesData
  .map(extractArticleData)
  .filter(articleData => {
    const articleUrl = articleData?.source_url;
    return articleUrl && typeof articleUrl === 'string' && !existingUrls.has(articleUrl);
  })
  .map(articleData => ({ json: articleData }));

// Logging with better formatting
const existingCount = Array.isArray(existingArticlesData) ? existingArticlesData.length : (existingArticlesData ? 1 : 0);
const newCount = newArticlesData.length;
const uniqueCount = uniqueNewArticles.length;

console.log(`📊 Database Status:`);
console.log(`   • Existing articles: ${existingCount}`);
console.log(`   • New articles from RSS: ${newCount}`);
console.log(`   • Unique articles to insert: ${uniqueCount}`);

if (uniqueCount === 0) {
  console.log(`ℹ️  No new articles to insert - all articles already exist`);
} else {
  console.log(`✅ Ready to insert ${uniqueCount} new articles`);
}

// Return the unique new articles
return uniqueNewArticles;
