class Kern < Formula
  desc "Designed, interactive web pages from your content, written by AI agents"
  homepage "https://github.com/zeyrie/kern"
  url "https://github.com/zeyrie/kern/releases/download/v0.2.3/kern-0.2.3.tgz"
  sha256 "c44e14cf649d82ccd7796053ccade9c6c2dd2b57692e4d3b1f7fc9349d081a9c"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
    man1.install libexec/"lib/node_modules/kern/man/kern.1"
  end

  def caveats
    <<~EOS
      Make a page:
        mkdir my-page && cd my-page
        kern init --format explainer      (or essay, report, guide)
      Put your notes in the folder, open it in your AI agent (OpenCode, Claude Code,
      Codex or Cursor) and ask: "Turn notes.md into this page."

        kern serve      watch the page while it is written
        kern check      lint, build and look at it in a browser
        kern build      the finished page, in dist/
        kern doctor     what works on this machine, and what unblocks the rest

      For agents started outside a project to know Kern:
        kern skill --global      (once; upgrades keep it current)

      More: man kern, kern --help, https://github.com/zeyrie/kern
    EOS
  end

  test do
    system bin/"kern", "init", "page", "--title", "Test"
    assert_path_exists testpath/"page/kern.json"
    assert_match "Building pages", shell_output("#{bin}/kern doctor page")
    system bin/"kern", "build", "page"
    assert_path_exists testpath/"page/dist/index.html"
  end
end
