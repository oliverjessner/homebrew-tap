class Fetchary < Formula
  desc "Stateless semantic web extraction for Node.js"
  homepage "https://github.com/oliverjessner/fetchary"
  url "https://registry.npmjs.org/fetchary/-/fetchary-2.2.1.tgz"
  sha256 "9ec253a4c20788bc16f9ddd9452dc734c26eda90bc6307516ac2f65b13e37813"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args,
           "--min-release-age-exclude=@oliverj/parse-phone-number",
           "--min-release-age-exclude=@puppeteer/browsers",
           "--min-release-age-exclude=puppeteer-core"
    system "node", libexec/"lib/node_modules/fetchary/cli/index.js", "browser", "install", "--no-history"
    bin.install_symlink libexec/"bin/fetchary"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fetchary --version")
  end
end
