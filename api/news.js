export default async function handler(req, res) {
    const { ticker } = req.query;
    if (!ticker) return res.status(400).json({ error: 'Ticker required' });
    
    const NEWS_API_KEY = process.env.NEWSDATA_API_KEY;
    const url = `https://newsdata.io/api/1/news?apikey=${NEWS_API_KEY}&q=${ticker}&language=en&size=5`;
    
    try {
        const response = await fetch(url);
        const data = await response.json();
        const articles = data.results?.map(article => ({
            title: article.title,
            link: article.link,
            pubDate: article.pubDate
        })) || [];
        res.status(200).json(articles);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch news' });
    }
}
