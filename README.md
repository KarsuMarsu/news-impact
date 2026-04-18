# News Impact Analyzer

Quantify how news moves stocks using mathematical models (event study, sentiment analysis, industry propagation).

## Setup

1. **Clone repository** and `cd` into folder.

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Set up environment variables**:
   ```bash
   cp .env.example .env
   ```
   Edit `.env` and add your API keys:
   ```
   GROQ_API_KEY=your_groq_api_key
   NEWSDATA_API_KEY=your_newsdata_api_key
   ALPHA_VANTAGE_API_KEY=your_alpha_vantage_key
   SUPABASE_URL=your_supabase_url (optional)
   SUPABASE_ANON_KEY=your_supabase_anon_key (optional)
   ```

### Local Development

Run the development server:
```bash
npm run dev
```

The app will be available at `http://localhost:3000`

### Deployment to Vercel

1. Push your code to GitHub
2. Import the project in Vercel
3. Add environment variables in Vercel dashboard:
   - `GROQ_API_KEY` (required)
   - `NEWSDATA_API_KEY` (required)
   - `ALPHA_VANTAGE_API_KEY` (required)
   - `SUPABASE_URL` (optional, for data persistence)
   - `SUPABASE_ANON_KEY` (optional, for data persistence)
4. Deploy

## Usage

1. Enter a stock ticker (e.g., AAPL, MSFT, GOOGL)
2. Click "Analyze Latest News"
3. View the results:
   - Latest news with sentiment scores
   - Composite impact score
   - Time decay analysis
   - Industry propagation effects

## API Endpoints

- `POST /api/analyze` - Analyze a news headline with Groq AI (body: `{ headline, ticker }`)
- `GET /api/news?ticker={TICKER}` - Fetch news for a ticker (returns array of articles)
- `GET /api/stock?ticker={TICKER}` - Fetch stock price history (returns array of date/close prices)
- `GET /api/event-study?ticker={TICKER}&days={DAYS}` - Compute event study analysis (abnormal returns, statistical significance, industry propagation)

## Project Structure

```
news-impact-analyzer/
├── index.html                 # Frontend dashboard
├── style.css                  # Styling
├── script.js                  # Frontend logic
├── api/
│   ├── analyze.js             # Vercel function: Groq sentiment analysis
│   ├── news.js                # Fetch news from NewsData.io
│   ├── stock.js               # Fetch price history from Alpha Vantage
│   └── event-study.js         # Compute event study analysis
├── supabase/
│   └── migrations/
│       └── 001_schema.sql     # Database schema (optional)
├── .env.example               # Environment variables template
├── vercel.json                # Vercel routing
├── package.json               # Dependencies
└── README.md                  # This file
```

## API Rate Limits

- **NewsData.io**: Free tier: 200 requests/day
- **Alpha Vantage**: Free tier: 25 requests/day, 5 requests/minute
- **Groq**: Generous free tier for development

## License

MIT
