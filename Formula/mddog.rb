class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.12.0/mdd-macos-arm64.tar.gz"
      sha256 "4a09c408b0e732a501d5e9485365941b954d4b53ad1204f599b1be0f6875b9e2"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.12.0/mdd-macos-x86_64.tar.gz"
      sha256 "39d5a2093f43b7353b0bf7bd8ebad2138fb49ed3c3e65e7da671a42bf6bdc8a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.12.0/mdd-linux-arm64.tar.gz"
      sha256 "c57c87f90d939f50b85d63d5ae2e424cfbdf66678b3ef1a4a497f33aeeb03d7b"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.12.0/mdd-linux-x86_64.tar.gz"
      sha256 "ae780abd6412777b592bcd628e40fa3a7241224029e144f3cfc0040763c21ce7"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
