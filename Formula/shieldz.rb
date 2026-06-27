class Shieldz < Formula
  desc "CLI for Shieldz, non-custodial crypto payments"
  homepage "https://shieldz.cash"
  url "https://registry.npmjs.org/@shieldz/cli/-/cli-0.1.0.tgz"
  sha256 "79f6169f4bce0765fe3a0d2bb8c7a590bd73103ebb868934aec7933abff90a1c"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/shieldz --version")
  end
end
