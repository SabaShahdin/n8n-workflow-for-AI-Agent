# n8n Review Sentiment (AI) — Mini Project

A minimal, **visually clear** workflow for HCCDA students: POST a product review → n8n calls **Ollama** (local LLM) → classify sentiment + keywords → store in **Postgres**.

## Stack
- **n8n** (workflow orchestrator) — http://localhost:5678
- **Ollama** (local LLM server) — http://localhost:11434
- **Postgres** (DB) — `reviews` table created via [`init.sql`](init.sql)

## Workflows

### 1. AI Review Sentiment ([`workflow_review_sentiment.json`](exports/workflow_review_sentiment.json))
- **POST** a product review to `/webhook/reviews/inbound`
- n8n builds a prompt and sends it to Ollama (LLM)
- Ollama classifies sentiment, extracts keywords, and gives a confidence score
- Result is parsed and inserted into the `reviews` table in Postgres

#### Example review payload:
```json
{
  "customer_name": "Ayesha",
  "customer_email": "ayesha@example.com",
  "product": "Heroes League Polo Shirt",
  "review_text": "The fabric is soft and comfy but delivery took too long. Overall satisfied but shipping needs improvement."
}
```

### 2. AI FAQ Agent ([`workflow_pass.json`](exports/workflow_pass.json))
- **POST** a question to `/webhook/faq/ask`
- n8n checks the `faq` table in Postgres for an answer
- If not found, Ollama generates an answer
- All Q&A pairs are logged in the `qa_logs` table

### 3. WhatsApp Auto Reply ([`whatsapp.json`](exports/whatsapp.json))
- **POST** WhatsApp webhook payload to `/webhook/whatsapp/reply`
- n8n extracts the message, prepares an auto-reply, logs it, and (optionally) writes to Google Sheets

## Database

- `reviews` table: created via [`init.sql`](init.sql)
- `faq` and `qa_logs` tables: created via [`db.sql`](db.sql)

## Quick Start (Windows 10 + Docker Desktop)
1. Open terminal in this folder:
   ```bash
   docker compose up -d
   ```
2. Access n8n at [http://localhost:5678](http://localhost:5678)
3. Import workflows from the [`exports/`](exports/) folder

## Samples

- Example review: [`sample_review.json`](samples/sample_review.json)