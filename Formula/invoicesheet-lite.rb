class InvoicesheetLite < Formula
  include Language::Python::Virtualenv

  desc "Convert up to 10 invoice PDFs per run to an Excel workbook locally (free lite)"
  homepage "https://payhip.com/b/RpDMK?utm_campaign=homebrew_invoice"
  url "https://files.pythonhosted.org/packages/2d/cc/f0195a67d3075337f20fb74a96e5ab0bdb7179088975b4f4df06431fda7c/invoicesheet_lite-0.1.0.tar.gz"
  sha256 "ff837c9fea67d1a10d00f81ca8bcc6fce074a8822e4a3f28d4bb0ab1ddf29e15"
  license "MIT"

  depends_on "python@3.12"

  resource "et-xmlfile" do
    url "https://files.pythonhosted.org/packages/source/e/et-xmlfile/et_xmlfile-2.0.0.tar.gz"
    sha256 "dab3f4764309081ce75662649be815c4c9081e88f0837825f90fd28317d4da54"
  end

  resource "openpyxl" do
    url "https://files.pythonhosted.org/packages/source/o/openpyxl/openpyxl-3.1.5.tar.gz"
    sha256 "cf0e3cf56142039133628b5acffe8ef0c12bc902d2aadd3e0fe5878dc08d1050"
  end

  resource "pypdf" do
    url "https://files.pythonhosted.org/packages/source/p/pypdf/pypdf-7.3.1.tar.gz"
    sha256 "b4ff1c72c540a8491e7bab197e34eb4f21db5d92e4c962a66b1cf4abf336e234"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      This is the free lite CLI: up to 10 invoice PDFs per run, basic fields.
      The full InvoiceSheet toolkit ($29) adds unlimited batches, the browser
      version, templates and sample packs:
        https://payhip.com/b/RpDMK?utm_campaign=homebrew_invoice
      Bundle with CSV Cleaner Toolkit ($39):
        https://bailey3039.gumroad.com/l/pfjeif?utm_campaign=homebrew_invoice
    EOS
  end

  test do
    assert_match "10", shell_output("#{bin}/invoicesheet-lite --help")
  end
end
