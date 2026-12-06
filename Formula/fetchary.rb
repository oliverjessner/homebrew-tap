class Fetchary < Formula
  desc "Stateless semantic web extraction for Node.js"
  homepage "https://github.com/oliverjessner/fetchary"
  url "https://registry.npmjs.org/fetchary/-/fetchary-3.2.0.tgz?fetchary-publish=61a29209-0dbb-40fc-ac5e-d52d07cda566-1"
  version "3.2.0"
  sha256 "2649315d3ea026172103693061a66085960efbbfe8c59a08375c67c9ba2d0d70"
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
