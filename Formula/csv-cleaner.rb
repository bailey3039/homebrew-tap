class CsvCleaner < Formula
  include Language::Python::Virtualenv

  desc "Clean messy CSV files locally: trim, dedupe, drop empty rows (free lite)"
  homepage "https://payhip.com/b/QKy7D?utm_campaign=homebrew_csv"
  url "https://files.pythonhosted.org/packages/0c/98/539ad45fdc596237e2f289a38a6a8bf957ba65a59f28a64ecd3b42088939/csv_cleaner_lite-0.1.2.tar.gz"
  sha256 "9bd984735d082b14b584a22cb4742d455689a72213ea6d4c4f345d25ad1d3644"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      This is the free lite CLI. The full CSV Cleaner Toolkit ($19) adds the
      browser tool suite: https://payhip.com/b/QKy7D?utm_campaign=homebrew_csv
      Bundle with InvoiceSheet ($39):
        https://bailey3039.gumroad.com/l/pfjeif?utm_campaign=homebrew_csv
    EOS
  end

  test do
    (testpath/"messy.csv").write "name,email\n Alice ,ALICE@Example.com\nAlice,alice@example.com\n"
    system bin/"csv-cleaner-lite", "--input", testpath/"messy.csv",
           "--output", testpath/"cleaned.csv"
    assert_match "Alice,alice@example.com", (testpath/"cleaned.csv").read
  end
end
