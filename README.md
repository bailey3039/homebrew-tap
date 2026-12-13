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

## InvoiceSheet Lite (free)

```bash
brew tap bailey3039/tap
brew install invoicesheet-lite
invoicesheet-lite ./my-invoices -o invoices.xlsx
```

Converts a folder of supplier invoice / receipt PDFs into one clean Excel
workbook (Invoices + Review sheets), entirely on your own computer.
Free lite tier: up to 10 PDF files per run, basic fields only.
Also on PyPI: `pip install invoicesheet-lite`
(https://pypi.org/project/invoicesheet-lite/).

### Free lite vs full toolkit

The full InvoiceSheet toolkit ($29) adds unlimited batches, the browser
version, templates and sample packs:
https://payhip.com/b/RpDMK?utm_campaign=homebrew_invoice

Bundle: InvoiceSheet + CSV Cleaner Toolkit $39
https://bailey3039.gumroad.com/l/pfjeif?utm_campaign=homebrew_invoice

This is a third-party tap, not part of homebrew-core.

Bundle: InvoiceSheet + CSV Cleaner Toolkit $39 https://bailey3039.gumroad.com/l/pfjeif?utm_source=github&utm_medium=referral&utm_campaign=bundle_cross_sell
