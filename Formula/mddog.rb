class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.0/mdd-macos-arm64.tar.gz"
      sha256 "f29468062997cd3330f564f169bb170399f3f2fd68ee3232452313b81ac8e71d"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.0/mdd-macos-x86_64.tar.gz"
      sha256 "69afb7717d33e2829485f7a578a6bae549d0fe7a6a2e1d372e57837e789064ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.0/mdd-linux-arm64.tar.gz"
      sha256 "89ea734f0bb942a8864380f9b899f28a13f731da9c0aab9719f5c15f6c84b7d8"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.10.0/mdd-linux-x86_64.tar.gz"
      sha256 "b61d276e7a14a866491f29dc0e541f072049a2209055076986d489d75f96952f"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
