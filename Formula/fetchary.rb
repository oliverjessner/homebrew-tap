class Fetchary < Formula
  desc "Stateless semantic web extraction for Node.js"
  homepage "https://github.com/oliverjessner/fetchary"
  url "https://registry.npmjs.org/fetchary/-/fetchary-2.2.2.tgz?fetchary-publish=e1f58440-820e-4963-b89f-3f6e5ade3cfb-1"
  version "2.2.2"
  revision 1
  sha256 "d00b4373704ff056bfca0e7174cf69ccb4b9e6c241dc78c74235dd97770329ae"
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
