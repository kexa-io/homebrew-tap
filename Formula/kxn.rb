class Kxn < Formula
  desc "Kexa Next Gen — multi-cloud compliance scanner in Rust"
  homepage "https://github.com/kexa-io/kxn"
  version "0.68.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.68.0/kxn-x86_64-apple-darwin.tar.gz"
      sha256 "8359f3a4658b384a75a16e991c4761845292e2f7b942357f87f607b4aaa989e4"
    end
    on_arm do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.68.0/kxn-aarch64-apple-darwin.tar.gz"
      sha256 "fe901f1025548044a41fa3fb580c04704bdded8598d60dfc1b634564ce40ec64"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.68.0/kxn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aa6df1b8f3a1f58401a74462ac93cfe6130f5110d6b9ba1e408a02a3b441bbf4"
    end
    on_arm do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.68.0/kxn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a5c596a49e826d896e5af83e99d7e9928cd7946fe2888c67e5ae0f8c2243cab"
    end
  end

  def install
    bin.install "kxn"
  end

  test do
    assert_match "kxn", shell_output("#{bin}/kxn --version")
  end
end
