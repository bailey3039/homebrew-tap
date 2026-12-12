class CsvCleaner < Formula
  desc "Clean messy CSV files locally: trim, dedupe, drop empty rows (free lite)"
  homepage "https://payhip.com/b/QKy7D?utm_campaign=homebrew_csv"
  url "https://github.com/bailey3039/homebrew-tap.git",
      revision: "6c1bbca9d81dbd51be2ae53b5e98c01e927f745c"
  version "0.1.0"

  depends_on "python@3.12"

  def install
    bin.install "lite/csv-cleaner-lite.py" => "csv-cleaner"
  end

  def caveats
    <<~EOS
      This is the free lite CLI. The full CSV Cleaner Toolkit ($19) adds the
      browser tool suite: https://payhip.com/b/QKy7D?utm_campaign=homebrew_csv
    EOS
  end

  test do
    (testpath/"messy.csv").write "name,email\n Alice ,ALICE@Example.com\nAlice,alice@example.com\n"
    system bin/"csv-cleaner", testpath/"messy.csv",
           "-o", testpath/"cleaned.csv", "--report", testpath/"report.json"
    assert_match "Alice,alice@example.com", (testpath/"cleaned.csv").read
  end
end
