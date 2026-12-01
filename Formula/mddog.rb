class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.1/mdd-macos-arm64.tar.gz"
      sha256 "9c329d404832075533095d65c6fa5472f64a133b28866aa6563c184ad718cf89"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.1/mdd-macos-x86_64.tar.gz"
      sha256 "4cde54f24f9915a8b69b250595abcc8a7488a7afb292acc3593a9dddbb741f01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.1/mdd-linux-arm64.tar.gz"
      sha256 "f9a2c8a8078d90a844634f64c54fe025e12e6b6d7fd7d71d2f42346b9a572f07"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.1/mdd-linux-x86_64.tar.gz"
      sha256 "2815e297b898500ce16af931fe4af5cafeef95203a0217c3262c57bd1478a627"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
