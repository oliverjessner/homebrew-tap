class Fetchary < Formula
  desc "Stateless semantic web extraction for Node.js"
  homepage "https://github.com/oliverjessner/fetchary"
  url "https://registry.npmjs.org/fetchary/-/fetchary-3.1.1.tgz?fetchary-publish=9ed5792f-8207-456e-91d2-93e9a3994ee2-1"
  version "3.1.1"
  sha256 "cb3beb217d75895436c86344d0847716a23b1f73fcd77accbaced2a328652517"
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
