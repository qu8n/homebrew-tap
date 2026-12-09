class Mddog < Formula
  desc "GitHub-style terminal Markdown viewer with big headings, diagrams, and math"
  homepage "https://mddog.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.1/mdd-macos-arm64.tar.gz"
      sha256 "b6df59738157a3f167c2adfc0079451c3e7563a4c2b8289664937dbfcad0e1f4"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.1/mdd-macos-x86_64.tar.gz"
      sha256 "4deda66a489ab7990a12b599d6145ff436797822d7f4b086edf7705a0357abbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.1/mdd-linux-arm64.tar.gz"
      sha256 "64d060e80af5903a6547b44deee4a91cd7562fed8a6a3becfad6cd679a60518d"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.1/mdd-linux-x86_64.tar.gz"
      sha256 "db29e6aa9fed7fc12a22cbacc2e8134ba0578244421478c1c6795995fa1b2a2c"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
