class Utheme < Formula
  desc "One theme for your whole Mac, switched from the menu bar or the terminal"
  homepage "https://github.com/andples/utheme"
  url "https://github.com/andples/utheme/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "25eed417a37ce594020b46f4e63716d857d53183305daa4da97c63918c474365"
  license "MIT"

  depends_on macos: :sonoma

  def install
    # SwiftPM's own sandbox can't nest inside Homebrew's build sandbox.
    inreplace "scripts/build-app.sh", "swift build -c", "swift build --disable-sandbox -c"
    system "./scripts/build-app.sh"
    prefix.install "build/utheme.app"
    bin.install_symlink prefix/"utheme.app/Contents/MacOS/utheme"
  end

  def caveats
    <<~EOS
      To show utheme in Launchpad and Spotlight, link it into Applications:
        ln -sf "#{opt_prefix}/utheme.app" /Applications/utheme.app

      Open utheme once to choose which apps to theme.
    EOS
  end

  test do
    assert_path_exists prefix/"utheme.app/Contents/MacOS/utheme-app"
    assert_match version.to_s, shell_output("#{bin}/utheme --version")
  end
end
