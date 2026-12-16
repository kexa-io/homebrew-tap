class Kxn < Formula
  desc "Kexa Next Gen — multi-cloud compliance scanner in Rust"
  homepage "https://github.com/kexa-io/kxn"
  version "0.70.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.70.0/kxn-x86_64-apple-darwin.tar.gz"
      sha256 "f61dc4e83ee333e50c2f9b5757c0796e67120ecc1f6b1849473423ed95bd99c9"
    end
    on_arm do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.70.0/kxn-aarch64-apple-darwin.tar.gz"
      sha256 "f25ea8f45c64f2b6829cf1d7fa49d57792ebfbf709dfed02e706f89bc17e5313"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.70.0/kxn-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc4c9bdf32548d6e636a2b9eee481297476e234743237faece40d749eec474a3"
    end
    on_arm do
      url "https://github.com/kexa-io/homebrew-tap/releases/download/v0.70.0/kxn-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46a8196e24f42f649c5652f934371d9541d83a336af9d49343b484b4ae7bf439"
    end
  end

  def install
    bin.install "kxn"
  end

  test do
    assert_match "kxn", shell_output("#{bin}/kxn --version")
  end
end
