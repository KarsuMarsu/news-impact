export default async function handler(req, res) {
    const { ticker } = req.query;
    if (!ticker) return res.status(400).json({ error: 'Ticker required' });
    
    const ALPHA_KEY = process.env.ALPHA_VANTAGE_API_KEY;
    const url = `https://www.alphavantage.co/query?function=TIME_SERIES_DAILY&symbol=${ticker}&apikey=${ALPHA_KEY}&outputsize=compact`;
    
    try {
        const response = await fetch(url);
        const data = await response.json();
        const timeSeries = data['Time Series (Daily)'];
        if (!timeSeries) return res.status(404).json({ error: 'No data' });
        
        const prices = Object.entries(timeSeries).slice(0, 30).map(([date, values]) => ({
            date,
            close: parseFloat(values['4. close'])
        }));
        res.status(200).json(prices);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Failed to fetch stock data' });
    }
}
