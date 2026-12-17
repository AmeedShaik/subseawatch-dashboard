# SUBSEAWATCH — Competitor Intelligence Terminal

Python pipeline that scrapes subsea competitor news (SLB/OneSubsea, Baker Hughes,
Subsea7, Saipem, TechnipFMC), classifies it, de-duplicates it and renders a
static HTML dashboard.

```
scrapers(_pro).py -> classify.py -> store.py -> generate_dashboard.py
     raw_items.json      fields       awards.json     output/dashboard.html
```

> Internal prototype. Keep the repository **private** and confirm approval
> before publishing the dashboard anywhere.

## Folder layout

| Path | Purpose |
|---|---|
| `templates/dashboard_template.html` | Dashboard template (placeholders `__LIVE_AWARDS_JSON__`, `__LAST_RUN_TIMESTAMP__`) |
| `data/awards.json` | Persistent de-duplicated store (seeded with 275 items) |
| `output/` | Rendered `dashboard.html` (git-ignored, regenerated) |
| `docs/` | Copy published by GitHub Actions (`index.html`) for GitHub Pages |
| `logs/` | `pipeline.log` (git-ignored) |
| `.github/workflows/update-dashboard.yml` | Scheduled run every 6 h |

## Windows quick start

1. Install **Python 3.10+** (tick *Add to PATH*) and **Git**.
2. Double-click **`setup.bat`** – creates `.venv`, installs packages, runs the self-test.
3. Double-click **`run_dashboard.bat`** – scrapes and opens <http://localhost:8000/dashboard.html>.
4. `rerender_only.bat` – re-renders from `data/awards.json` without scraping.

Manual equivalent:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
python test_pipeline.py
python run_pipeline.py --source rss --serve 8000
```

Optional stealth fetching for primary newsrooms:

```powershell
pip install "scrapling[fetchers]"
scrapling install
python run_pipeline.py --source primary --serve 8000
```

## Command options

| Command | Effect |
|---|---|
| `python run_pipeline.py` | Full run using `config.USE_PRIMARY_SOURCES` |
| `--source rss` | Google-News RSS feeds (reliable, no browser) |
| `--source primary` | Company newsrooms (needs Scrapling fetchers) |
| `--no-scrape` | Re-render from store only |
| `--serve 8000` | Serve `output/` after the run |

## Push to GitHub

1. Create an **empty private** repo `subseawatch-dashboard` on GitHub (no README).
2. Run: `push_to_github.bat https://github.com/<USER>/subseawatch-dashboard.git`

## Automatic updates (GitHub Actions)

The workflow runs every 6 hours (and on demand via **Actions → Update SUBSEAWATCH
dashboard → Run workflow**). It installs `requirements-ci.txt`, runs the offline
tests, scrapes RSS, then commits `data/awards.json` and `docs/index.html`.

Enable it: **Settings → Actions → General → Workflow permissions → Read and write**.

## Optional: GitHub Pages

**Settings → Pages → Deploy from a branch → `main` / `/docs`.**
Note: Pages sites are publicly reachable unless your plan supports private Pages.

## Configuration

Edit `config.py`: sources, keyword maps, `LOOKBACK_DAYS`, `FEED_MAX_ITEMS`,
`AUTO_REFRESH_SECONDS`, `FETCH_BACKEND`.

Extracted fields are keyword-based first-pass values — verify against the linked
source before external use.
