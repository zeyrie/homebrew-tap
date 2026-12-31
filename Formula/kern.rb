class Kern < Formula
  desc "Designed, interactive web pages from your content, written by AI agents"
  homepage "https://github.com/zeyrie/kern"
  url "https://github.com/zeyrie/kern/releases/download/v0.1.1/kern-0.1.1.tgz"
  sha256 "fdd55fcf5eb7998408837e836c18ced031f726c3e62216dc9f088c2957f56ab7"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    system bin/"kern", "init", "page", "--title", "Test"
    assert_path_exists testpath/"page/kern.json"
    assert_match "Building pages", shell_output("#{bin}/kern doctor page")
    system bin/"kern", "build", "page"
    assert_path_exists testpath/"page/dist/index.html"
  end
end
