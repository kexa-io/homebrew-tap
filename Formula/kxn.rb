class Kxn < Formula
  desc "Kexa Next Gen — multi-cloud compliance scanner in Rust"
  homepage "https://github.com/kexa-io/kxn"
  version "0.69.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.69.0/kxn-x86_64-apple-darwin.tar.gz"
      sha256 "b3a6514337ff2e8fe10f0241cf83b9fea91b6571b3e7de48eb7d2558cdef8ee9"
    end
    on_arm do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.69.0/kxn-aarch64-apple-darwin.tar.gz"
      sha256 "e8c47593a59837a958a898eedb382ba0a272a2ed079585e3234152215cc43935"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.69.0/kxn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43c4733d75cd21387b2da99baeb5576494e3705b4ae6a4613b6cbdc4667e655d"
    end
    on_arm do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.69.0/kxn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10f9ffb8037e8d3144633fdd5ca7a68a474bf54ab4f98a7a2db50ac4ed8112b9"
    end
  end

  def install
    bin.install "kxn"
  end

  test do
    assert_match "kxn", shell_output("#{bin}/kxn --version")
  end
end
