export default async function handler(req, res) {
    if (req.method !== 'POST') return res.status(405).end();
    
    const { headline, ticker } = req.body;
    if (!headline) return res.status(400).json({ error: 'Headline required' });
    
    const GROQ_API_KEY = process.env.GROQ_API_KEY;
    
    const prompt = `You are a financial sentiment analyst. Analyze the following news headline for ticker ${ticker || 'unknown'}.
Return JSON only with fields: sentiment (integer -10 to +10), impact_magnitude (float 0-20), time_horizon ("short", "medium", "long"), reasoning (string).
Headline: "${headline}"`;
    
    try {
        const response = await fetch('https://api.groq.com/openai/v1/chat/completions', {
            method: 'POST',
            headers: {
                'Authorization': `Bearer ${GROQ_API_KEY}`,
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                model: 'llama3-70b-8192',
                messages: [{ role: 'user', content: prompt }],
                temperature: 0.3,
                response_format: { type: 'json_object' }
            })
        });
        
        const data = await response.json();
        const result = JSON.parse(data.choices[0].message.content);
        
        // Optionally store in Supabase (omitted for brevity)
        
        res.status(200).json({
            title: headline,
            sentiment: result.sentiment,
            impact_magnitude: result.impact_magnitude,
            time_horizon: result.time_horizon,
            reasoning: result.reasoning
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Analysis failed' });
    }
}
