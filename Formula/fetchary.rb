class Fetchary < Formula
  desc "Stateless semantic web extraction for Node.js"
  homepage "https://github.com/oliverjessner/fetchary"
  url "https://registry.npmjs.org/fetchary/-/fetchary-4.0.0.tgz?fetchary-publish=6eeffdbf-50fd-411d-82f7-3f4c493a464f-1"
  version "4.0.0"
  sha256 "53788b60b1d3ea5b66f39499cb6a0ce05c4d86a00f3bd1c361486fd8643ec040"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args,
           "--min-release-age-exclude=@oliverj/parse-phone-number",
           "--min-release-age-exclude=@puppeteer/browsers",
           "--min-release-age-exclude=puppeteer-core"
    bin.install_symlink libexec/"bin/fetchary"
  end

  post_install_steps do
    run "opt/node/bin/node", base: :homebrew_prefix,
        args: ["{{libexec}}/lib/node_modules/fetchary/cli/index.js", "browser", "install", "--no-history"],
        writable_paths: ["lib/node_modules/fetchary/.fetchary-browsers"],
        writable_base: :libexec,
        network_access: true,
        print_stdout: true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fetchary --version")
  end
end
