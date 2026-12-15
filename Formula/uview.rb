class Uview < Formula
  desc "Minimal macOS image viewer built to be clean, quick and customisable"
  homepage "https://github.com/andples/uview"
  url "https://github.com/andples/uview/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ccae89c6dafa439876b3ee31c0c128b3fc13826cbe9d00d9c100b6b7487164e8"
  license "MIT"

  depends_on macos: :ventura

  def install
    # SwiftPM's own sandbox can't nest inside Homebrew's build sandbox.
    inreplace "scripts/build-app.sh", "swift build -c", "swift build --disable-sandbox -c"
    system "./scripts/build-app.sh"
    prefix.install "build/uview.app"
    # The command is the app's own executable, which finds its app through the symlink.
    bin.install_symlink prefix/"uview.app/Contents/MacOS/uview"
  end

  def caveats
    <<~EOS
      To show uview in Launchpad and Spotlight, link it into Applications:
        ln -sf "#{opt_prefix}/uview.app" /Applications/uview.app

      Open an image with `uview photo.png`.
      To make uview the default app for images, run `uview --set-default`.
    EOS
  end

  test do
    assert_path_exists prefix/"uview.app/Contents/MacOS/uview"
    assert_match version.to_s, shell_output("#{bin}/uview --version")
  end
end
