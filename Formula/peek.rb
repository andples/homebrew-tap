class Peek < Formula
  desc "Minimal macOS Markdown viewer built to be clean, quick and customisable"
  homepage "https://github.com/andples/peek"
  url "https://github.com/andples/peek/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "952ecb01e5c5246a970a2a37a52c53f10ee7f0716c9b1ce7dcb036bf1a3e62d2"
  license "MIT"

  option "with-diagrams", "Include Mermaid diagrams (adds about 5.5 MB)"

  depends_on macos: :sonoma

  def install
    # SwiftPM's own sandbox can't nest inside Homebrew's build sandbox.
    inreplace "scripts/build-app.sh", "swift build -c", "swift build --disable-sandbox -c"
    args = []
    args << "--with-diagrams" if build.with? "diagrams"
    system "./scripts/build-app.sh", *args
    prefix.install "build/Peek.app"
    (bin/"peek").write <<~SH
      #!/bin/sh
      exec open -a "#{opt_prefix}/Peek.app" "$@"
    SH
  end

  def caveats
    <<~EOS
      To show Peek in Launchpad and Spotlight, link it into Applications:
        ln -sf "#{opt_prefix}/Peek.app" /Applications/Peek.app

      Open a file with `peek notes.md`.
    EOS
  end

  test do
    assert_path_exists prefix/"Peek.app/Contents/MacOS/Peek"
  end
end
