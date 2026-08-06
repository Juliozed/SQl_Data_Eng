# Standing out: AI-era data engineering additions to the Ticketmaster project

Every one of these can be a real, working piece of the project — not a bullet point on a resume with nothing behind it. Here's where each one lands in what we're already building, plus what to learn and what's free.

---

## 1. RAG pipelines & vector databases

**Where it plugs in:** After the warehouse is built, add a "chat with your data" layer — a small RAG app where you ask natural-language questions ("which markets had the worst pricing volatility in Q2?") and it retrieves relevant rows/summaries and answers with an LLM.

**What to actually build:**
- Embed event/venue descriptions and your written SQL insights (not raw rows — text you've generated, like your KPI write-ups) into a vector store
- Free vector DB options: **Chroma** (local, dead simple, no account needed) or **Qdrant** (free tier cloud, more production-like)
- Embeddings: **sentence-transformers** (free, local, no API cost) or free tier of an embedding API
- Orchestration: **LangChain** or **LlamaIndex** (both free, both heavily used in real job postings right now)

**Why it matters to interviewers:** RAG is the #1 thing hiring managers ask about right now because most candidates have only used ChatGPT, not *built* retrieval infrastructure. Even a small working RAG demo answering questions about your own warehouse data puts you ahead of most candidates at your level.

**Where it lives in the repo:** new `/rag` folder, separate from the core ETL — this is a bonus capability layered on top, not a replacement for the SQL/Power BI work.

---

## 2. Data governance

**Where it plugs in:** This is documentation + process, not new code — and it's exactly what the job posting means by "ensure quality, consistency, and availability under established data governance policies."

**What to actually produce:**
- A `docs/data_dictionary.md` — every column in every table, its source, its type, its meaning, who/what "owns" it
- A `docs/lineage.md` — a simple diagram or table showing raw API field → staging table → warehouse table → Power BI metric, so anyone can trace a number back to its source
- Data freshness/SLA notes: how often the DAG runs, what happens if a run fails, how staleness is flagged

**Why it matters:** Governance is one of the least sexy, most consistently asked-about skills in real DE interviews, because it's where most junior candidates have literally nothing to say. A two-page data dictionary and lineage doc costs you an afternoon and answers an entire category of interview questions.

---

## 3. Data security & compliance

**Where it plugs in:** You've already started this with `.env`/`.gitignore` — now make it explicit and documented.

**What to actually do:**
- Document your secrets-management approach in the README (env vars, never committed, `.env.example` pattern)
- Add least-privilege thinking: your Azure SQL connection should use a role/user with only the permissions the pipeline needs, not the admin account — this is a real, checkable thing you can screenshot
- If any event/venue data resembles PII (it mostly won't with Ticketmaster, but note it explicitly), write one paragraph on how you'd handle it if it did — this shows you think about it even when the dataset doesn't force you to
- Mention GDPR/data retention concepts at a conceptual level in `docs/security_notes.md` — you don't need a certification, just show you know the vocabulary and where it would apply

**Why it matters:** You almost never get asked to *implement* full compliance in a portfolio project — but being able to talk fluently about least-privilege access and secrets hygiene, backed by a real repo where you actually did it, is a strong signal.

---

## 4. Architectural design

**Where it plugs in:** The diagram I showed you earlier is the start — take it further into an actual architecture decision record.

**What to actually produce:**
- A `docs/architecture_decisions.md` — short entries like: "Why Airflow over cron: needs retries, backfills, and observable task history. Why star schema over normalized OLTP-style tables: analytical queries and Power BI both want denormalized, fast-to-join structures."
- This is the ADR (Architecture Decision Record) pattern real engineering orgs use — free to learn, instantly recognizable to anyone who's worked at a company with engineering maturity

**Why it matters:** Anyone can draw a box diagram after watching a tutorial. Very few junior candidates can articulate *why* they chose each piece over the alternative. This is the single highest-leverage document in the whole repo for interview prep — it's literally your interview answers, pre-written.

---

## 5. Cost optimization

**Where it plugs in:** You're on Azure free tier, so this is a genuine, live constraint — not hypothetical.

**What to actually do:**
- Track and document your actual Azure usage against the free tier limits (Blob Storage's 5GB, SQL Database's free serverless compute-seconds) in `docs/cost_notes.md`
- Talk about *design choices* that save cost even at scale: partitioning blob storage by date so you're not scanning everything, using serverless SQL tiers that pause when idle, batching API calls instead of hammering the endpoint
- One sentence in your README on what you'd change at production scale (e.g. "at scale I'd move raw storage to a lifecycle-tiered Blob container and use Synapse serverless SQL for ad hoc querying instead of a persistent DB")

**Why it matters:** Cost-awareness is a maturity signal — it tells an interviewer you think like someone who'll actually own a budget line, not just someone who can make a pipeline run once.

---

## 6. Handling messy real-world data

**Where it plugs in:** This is Phase 4 of the plan, already scheduled — just make sure you document it properly instead of quietly fixing things and moving on.

**What to actually do:**
- Keep a running `docs/data_quality_log.md` as you go: every null, duplicate, inconsistent date format, weird nested field you hit in the real API response, what you decided to do about it, and why
- Distinguish between "fixed" and "flagged" — some messy data you clean, some you deliberately leave visible with a flag column (e.g. `price_data_missing = true`) rather than silently imputing a number, because silent imputation without a compelling reason is a common junior mistake

**Why it matters:** This is the thing static Kaggle CSVs literally cannot teach you, and it's exactly why you moved off a CSV to a live API. This log is often the most interesting part of a portfolio project in interviews because it's where your actual judgment shows.

---

## How this changes the schedule

None of this needs its own separate week — it's mostly documentation discipline (write the doc *as you hit the decision*, not after) plus one add-on module (RAG) at the end. Rough addition: +2-3 days total, mostly Week 3, plus the RAG piece as a stretch goal after Power BI is done if time allows.

When you're back, we'll pick up wherever you left off in the terminal.
