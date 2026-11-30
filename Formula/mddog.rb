class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.0/mdd-macos-arm64.tar.gz"
      sha256 "ffbad4c362f769c1fe8bde74c8b2f62cfa3de11262747845f5f69a2f520ad750"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.0/mdd-macos-x86_64.tar.gz"
      sha256 "d6e3da3828dd495315e4335ce2096d0718006668bdd9c0e225a507b8f1a1442d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.0/mdd-linux-arm64.tar.gz"
      sha256 "21292ea8cdb7f03229c181ccbeeef25cd31c61d9ab59e3005c6fc3f631ccd244"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.7.0/mdd-linux-x86_64.tar.gz"
      sha256 "622356baddbf5c692679546fd82c0acd32e3b8983d771f6456aba1d05e294c18"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
