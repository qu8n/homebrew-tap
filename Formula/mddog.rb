class Mddog < Formula
  desc "GitHub-style terminal Markdown viewer with big headings, diagrams, and math"
  homepage "https://mddog.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.0/mdd-macos-arm64.tar.gz"
      sha256 "5ec0c1ab3f3152b09603017fc825a3846760948fd8d6846787ad3ccd47c984d1"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.0/mdd-macos-x86_64.tar.gz"
      sha256 "41d16e5202613988755a3d2534884555bd9bc1bda12a455b3199298c8c1be78d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.0/mdd-linux-arm64.tar.gz"
      sha256 "f712614533fd0467ccc892465d721f39a06c66b3e8685f2ba3d211d7f42cf8d1"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.13.0/mdd-linux-x86_64.tar.gz"
      sha256 "7a3ed5bb011eb59c55a391f50472b36167d4765ed3da4f1bf8ac6d2b888b6a40"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
