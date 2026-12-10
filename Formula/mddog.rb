class Mddog < Formula
  desc "GitHub-style terminal Markdown viewer with big headings, diagrams, and math"
  homepage "https://mddog.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.15.0/mdd-macos-arm64.tar.gz"
      sha256 "5af240b76f4b81aea520358cef90da20996007e5d4e71b0808c16805dffef9c6"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.15.0/mdd-macos-x86_64.tar.gz"
      sha256 "34dae30e8cecca2ce23471b3ce883edcbd8b347a327fa1702b62f4d10e5ac2b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.15.0/mdd-linux-arm64.tar.gz"
      sha256 "38528d5573f994d04699b333986758ab274a914878b93b90966143281a08fe7b"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.15.0/mdd-linux-x86_64.tar.gz"
      sha256 "fdad53978ed22009b38019e651cfc146427535acb4cd22b32acef092d92f4773"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
