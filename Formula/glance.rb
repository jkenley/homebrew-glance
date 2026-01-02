class Glance < Formula
  desc "AI-powered web reader for your terminal – Fetch, extract, and summarize webpages with local or cloud AI"
  homepage "https://github.com/jkenley/glance-cli"
  url "https://registry.npmjs.org/glance-cli/-/glance-cli-0.8.4.tgz"
  sha256 "1350b3115f4ff31098d71654f69bd7ca14a6865669a15f1e886d4a1ff648c872"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "glance-cli", shell_output("#{bin}/glance --version")
  end
end