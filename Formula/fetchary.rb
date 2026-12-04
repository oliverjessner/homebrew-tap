class Fetchary < Formula
  desc "Stateless semantic web extraction for Node.js"
  homepage "https://github.com/oliverjessner/fetchary"
  url "https://registry.npmjs.org/fetchary/-/fetchary-3.0.2.tgz?fetchary-publish=eec39057-071e-44a7-b31d-c1916e84e84d-1"
  version "3.0.2"
  sha256 "6017051a11a5c94dd4f12c88a53eac81c32471e19f42ac969b869cb6046207e3"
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
