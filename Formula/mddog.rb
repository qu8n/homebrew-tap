class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.1/mdd-macos-arm64.tar.gz"
      sha256 "b3f4b2d393e54d2d95c47aa3982e68055cb0a10da9fb913891d7ce692304da8f"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.1/mdd-macos-x86_64.tar.gz"
      sha256 "b41fc22dcfaa3a22826c8c97dceb7f010126994dafadaf41339d89574f96cda8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.1/mdd-linux-arm64.tar.gz"
      sha256 "1309c4c295eb02efa882a165ddf0c2981047e4a209cd8b41498e0a0f46ad205a"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.1/mdd-linux-x86_64.tar.gz"
      sha256 "c3827cc1a5d83750b50d338a77d01032c3ae30e6005f8c0b68378b03f247f3e4"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
