# rBrowser's formula in the tap degoya/homebrew-rbrowser, for Linux x86-64 (RB-110-04). Rendered from
# packaging/homebrew/rbrowser.rb.in in degoya/rBrowser by scripts/package-managers.sh, and
# replaced by the release workflow with every release: change the template, not this file.
# macOS has the cask (Casks/rbrowser.rb), since the macOS package is an app bundle. The Linux
# tarball arrives with RB-110-01; until a release carries it, this file is not written.
class Rbrowser < Formula
  desc "Development browser that shows every breakpoint of a site at once"
  homepage "https://github.com/degoya/rBrowser"
  url "https://github.com/degoya/rBrowser/releases/download/v0.9.16/rbrowser-0.9.16-linux-x64.tar.gz"
  sha256 "39dfc7bc165e2871cc4e38d824fea85a9e2175a36c2f81bad08ce6dcd41d48a0"
  version "0.9.16"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :x86_64
  depends_on :linux

  def install
    # The archive stays together in libexec: rBrowser runs CEF, Node and its bundled plugins from
    # beside the executable. bin/ gets a script that execs the real file, so the program runs from
    # the Cellar, where its update check sees that Homebrew updates it.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"rbrowser"
  end

  def caveats
    <<~EOS
      rBrowser is a desktop program: start it from a graphical session with `rbrowser`.
      Update it with `brew upgrade rbrowser`; it does not replace itself.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rbrowser --version")
  end
end
