# From Online Learning to Online Selling (MIS 500 Midterm)

## What is here
| File | Purpose |
|---|---|
| `KitKu_Midterm_Analysis.ipynb` | Full analysis, already executed |
| `queries.sql` | The five SQL queries (SQLite) |
| `data/GlobalFindexDatabase2025.csv` | Not stored here (17.6 MB). The notebook downloads it from the World Bank automatically on first run |
| `data/gdp_wb.csv`, `data/population_wb.csv` | World Bank GDP and population series, from DataHub |
| `outputs/`, `figures/` | Tables and figures used in the report |
| `requirements.txt` | Package versions used |

## How to reproduce
**Jupyter:** run `pip install -r requirements.txt`, open the notebook, choose *Run All*.

**Google Colab:** open the notebook and choose *Run all*. The notebook downloads the World Bank survey file (and the GDP and population files, if missing) on the first run.

Direct link to the survey file: https://thedocs.worldbank.org/en/doc/be6615202d1f08a25855c8ac2d615122-0050012025/related/GlobalFindexDatabase2025.csv

The random seed is 500, so the bootstrap intervals are repeatable.

## Data sources
- Survey: https://www.worldbank.org/en/publication/globalfindex/download-data
- GDP: https://github.com/datasets/gdp
- Population: https://github.com/datasets/population

The survey file came from public GitHub mirrors of the World Bank file. Three copies were byte-identical, and the Cambodia 2021 row was matched to the World Bank's own file.
SHA-256: `dce89f60a9aceaf60a7be62b56b6a52e4d47405ee48fe2e2227da60f2a9d51cd`

GDP and population series are revised over time, so a fresh download may change the GDP control slightly.
