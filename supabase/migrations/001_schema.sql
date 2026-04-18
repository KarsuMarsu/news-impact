-- Enable extensions
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Raw news table
CREATE TABLE raw_news (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title TEXT NOT NULL,
    source TEXT,
    published_at TIMESTAMPTZ NOT NULL,
    url TEXT UNIQUE,
    tickers_mentioned TEXT[],
    raw_content TEXT,
    created_at TIMESTAMPTZ DEFAULT now()
);

-- Analyzed news (Groq output)
CREATE TABLE analyzed_news (
    id UUID PRIMARY KEY REFERENCES raw_news(id) ON DELETE CASCADE,
    sentiment_score FLOAT,
    impact_magnitude FLOAT,
    time_horizon TEXT,
    affected_primary_tickers TEXT[],
    affected_industry TEXT,
    confidence FLOAT,
    reasoning TEXT
);

-- Price history
CREATE TABLE price_history (
    ticker TEXT NOT NULL,
    date DATE NOT NULL,
    open FLOAT,
    high FLOAT,
    low FLOAT,
    close FLOAT,
    volume BIGINT,
    PRIMARY KEY (ticker, date)
);

-- Event impact (computed)
CREATE TABLE event_impact (
    event_id UUID REFERENCES analyzed_news(id) ON DELETE CASCADE,
    ticker TEXT NOT NULL,
    abnormal_return_1d FLOAT,
    abnormal_return_3d FLOAT,
    abnormal_return_5d FLOAT,
    cumulative_abnormal_return FLOAT,
    statistical_significance FLOAT,
    peak_day INT,
    duration_days INT,
    PRIMARY KEY (event_id, ticker)
);

-- GICS mapping table (populate from external source)
CREATE TABLE gics_mapping (
    ticker TEXT PRIMARY KEY,
    sector TEXT,
    industry_group TEXT,
    industry TEXT,
    sub_industry TEXT
);

-- Create indexes for performance
CREATE INDEX idx_raw_news_published_at ON raw_news(published_at DESC);
CREATE INDEX idx_raw_news_tickers ON raw_news USING GIN(tickers_mentioned);
CREATE INDEX idx_price_history_ticker_date ON price_history(ticker, date DESC);
CREATE INDEX idx_event_impact_ticker ON event_impact(ticker);

-- Enable Row Level Security
ALTER TABLE raw_news ENABLE ROW LEVEL SECURITY;
ALTER TABLE analyzed_news ENABLE ROW LEVEL SECURITY;
ALTER TABLE price_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE event_impact ENABLE ROW LEVEL SECURITY;
ALTER TABLE gics_mapping ENABLE ROW LEVEL SECURITY;

-- Create policies (adjust as needed for your security requirements)
CREATE POLICY "Allow read access to raw_news"
    ON raw_news FOR SELECT
    USING (true);

CREATE POLICY "Allow insert of raw_news"
    ON raw_news FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Allow read access to analyzed_news"
    ON analyzed_news FOR SELECT
    USING (true);

CREATE POLICY "Allow insert of analyzed_news"
    ON analyzed_news FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Allow read access to price_history"
    ON price_history FOR SELECT
    USING (true);

CREATE POLICY "Allow insert of price_history"
    ON price_history FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Allow read access to event_impact"
    ON event_impact FOR SELECT
    USING (true);

CREATE POLICY "Allow insert of event_impact"
    ON event_impact FOR INSERT
    WITH CHECK (true);

CREATE POLICY "Allow read access to gics_mapping"
    ON gics_mapping FOR SELECT
    USING (true);

CREATE POLICY "Allow insert of gics_mapping"
    ON gics_mapping FOR INSERT
    WITH CHECK (true);
