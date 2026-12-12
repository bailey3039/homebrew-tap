# bailey3039 Homebrew Tap

Free lite tools by bailey3039, installable with Homebrew (macOS / Linux).

## CSV Cleaner Lite (free)

```bash
brew tap bailey3039/tap
brew install csv-cleaner
csv-cleaner messy.csv -o cleaned.csv
```

Trims whitespace, drops empty rows, removes duplicate rows, and lowercases
email columns. Runs locally with Python 3.10+; no uploads, no dependencies.

Also available from the package registries:

```bash
pip install csv-cleaner-lite    # https://pypi.org/project/csv-cleaner-lite/
cargo install csv-cleaner-lite  # https://crates.io/crates/csv-cleaner-lite
```

### Free lite vs full toolkit

This tap installs the free lite CLI (single-file cleaner above).

The full CSV Cleaner Toolkit ($19) adds the browser tool suite
(delimiter conversion, column extract/reorder, merge/split, find-replace,
and more): https://payhip.com/b/QKy7D?utm_campaign=homebrew_csv

This is a third-party tap, not part of homebrew-core.

Bundle: InvoiceSheet + CSV Cleaner Toolkit $39 https://bailey3039.gumroad.com/l/pfjeif?utm_source=github&utm_medium=referral&utm_campaign=bundle_cross_sell
