class Protonurl < Formula
  desc "End-to-end encrypted, one-time secret links from the command-line"
  homepage "https://protonurl.com/en/integrations.html"
  url "https://registry.npmjs.org/protonurl/-/protonurl-0.1.0.tgz"
  sha256 "456fc22a634727de9e2299ebd25a1760b2944abe2aacf6f86a515c6286687e63"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/protonurl --version").strip
    assert_equal 40, shell_output("#{bin}/protonurl generate 40").strip.length
    # Sans clé d'API : erreur explicite, sans appel réseau
    output = shell_output("PROTONURL_API_KEY= #{bin}/protonurl create test 2>&1", 1)
    assert_match "API key", output
  end
end
