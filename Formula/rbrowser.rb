# rBrowser's formula in the tap degoya/homebrew-rbrowser, for Linux x86-64 (RB-110-04). Rendered from
# packaging/homebrew/rbrowser.rb.in in degoya/rBrowser by scripts/package-managers.sh, and
# replaced by the release workflow with every release: change the template, not this file.
# macOS has the cask (Casks/rbrowser.rb), since the macOS package is an app bundle. The Linux
# tarball arrives with RB-110-01; until a release carries it, this file is not written.
class Rbrowser < Formula
  desc "Development browser that shows every breakpoint of a site at once"
  homepage "https://github.com/degoya/rBrowser"
  url "https://github.com/degoya/rBrowser/releases/download/v0.9.17/rbrowser-0.9.17-linux-x64.tar.gz"
  sha256 "5a3f6103f5211f2235c1b4fa19385ebfbaa04628fb8b3db47103ec96d4fca7f3"
  version "0.9.17"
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
