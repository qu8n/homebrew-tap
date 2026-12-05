class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.11.0/mdd-macos-arm64.tar.gz"
      sha256 "b4e59c0f6b6a5bfff39434ee79d6014473d8f4761da233a90d6c477b2b9513b3"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.11.0/mdd-macos-x86_64.tar.gz"
      sha256 "1d1dcd8780fc17ae534c1c20ff530cf3a1c63b72059d5f1862febb8fd65f9b26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.11.0/mdd-linux-arm64.tar.gz"
      sha256 "b7518fe240c041fe3055278b056b28dd21b8b60756f5fad49fd1edac75c76264"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.11.0/mdd-linux-x86_64.tar.gz"
      sha256 "52be914cd71ab92d444c1ecee8d4a1d83853bb45a57f4ffd892e8d906035f6d9"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
