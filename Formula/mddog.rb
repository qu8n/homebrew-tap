class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.1/mdd-macos-arm64.tar.gz"
      sha256 "2db7846978ccf3f6f56ca735c2b16b2e96521deb73ad09976d858942a8796233"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.1/mdd-macos-x86_64.tar.gz"
      sha256 "c5918fe8534436896eb9245f6534417fed75c586de8ec338d15d1aa9a788f63b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.1/mdd-linux-arm64.tar.gz"
      sha256 "d0091c34e9116bc63e5e4fb575afe187286e3ecea6bbd476a2cc3319965158ec"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.1/mdd-linux-x86_64.tar.gz"
      sha256 "6e125be3739b0a699be0ddad0eafb7fa6954a431183d511dbefef8de72309da9"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
