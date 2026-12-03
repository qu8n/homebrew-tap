class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.0/mdd-macos-arm64.tar.gz"
      sha256 "e749196f738b44b4f2680e7b6ca3edc047370b84342ae4920e7e67834afb2c2f"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.0/mdd-macos-x86_64.tar.gz"
      sha256 "066ae94cfb490c71a52c0be9d96710a5f3505c1b7396f9b7892c72cb804f9872"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.0/mdd-linux-arm64.tar.gz"
      sha256 "09e076a21d9a095038654b038a3dad4b9cf2fc2ce48d367cdf64a7deeaa121be"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.9.0/mdd-linux-x86_64.tar.gz"
      sha256 "3e899787fc14ad64c39773b342136aed7ad330f107c31104c20e7d7a57ef2c41"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
