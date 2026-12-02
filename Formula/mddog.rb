class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.2/mdd-macos-arm64.tar.gz"
      sha256 "37740841201b18af5590086b199e857899e116f773b14c6ae5b748fc30e14300"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.2/mdd-macos-x86_64.tar.gz"
      sha256 "5812db116f0bf4aaed09bbb088930f99878535e1d3925db87307026116a6dcb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.2/mdd-linux-arm64.tar.gz"
      sha256 "f81c88dca733cb21ce0588d3c9333c460e8fa5a1388310300e069cb224505942"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.2/mdd-linux-x86_64.tar.gz"
      sha256 "510aff471e1307eca6ee6d4f2eb7da253837bb6b384cd24bbc50cec0c18b3fca"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
