class Ttyp < Formula
  desc "Monkeytype-style TUI typing test"
  homepage "https://github.com/andples/tui-type"
  version "2.9.0"
  license "MIT"

  # Prebuilt by .github/workflows/release.yml in andples/tui-type; written by
  # scripts/release.sh, don't edit by hand.
  on_macos do
    on_arm do
      url "https://github.com/andples/tui-type/releases/download/v2.9.0/ttyp-aarch64-apple-darwin.tar.gz"
      sha256 "c3ab628379f39c09ac389885c0a7d88fab72fa0f55ee85660500628c92800003"
    end
    on_intel do
      url "https://github.com/andples/tui-type/releases/download/v2.9.0/ttyp-x86_64-apple-darwin.tar.gz"
      sha256 "bb2b93521e28a76f2480b238f64855dc0db31d52040fbef8f14b38c8d548b523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andples/tui-type/releases/download/v2.9.0/ttyp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8adcdd3514e2f82f70b36e4f5a88e7d2c49ee45923b9e17008753a00baeb10ae"
    end
    on_intel do
      url "https://github.com/andples/tui-type/releases/download/v2.9.0/ttyp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6ea5b3475f7a033caa44cae74564416eb109c86081ac6af2f87ae459468f5b71"
    end
  end

  head do
    url "https://github.com/andples/tui-type.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "ttyp"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ttyp --version")
  end
end
