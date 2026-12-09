class Mddog < Formula
  desc "GitHub-style terminal Markdown viewer with big headings, diagrams, and math"
  homepage "https://mddog.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.14.0/mdd-macos-arm64.tar.gz"
      sha256 "4ffb0b82a1f010d7dc25c59954db8882c4d8e71fe7dab110a6ca93d3f3617c4c"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.14.0/mdd-macos-x86_64.tar.gz"
      sha256 "3cfd28800d233fdbaf44d84c400e291ad1e4fe57d53987a8550245742b73021b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.14.0/mdd-linux-arm64.tar.gz"
      sha256 "1aeb6b037d3eff92a55019300e7291d972e4c76e2cfd3474fa9fd9e476b6f22c"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.14.0/mdd-linux-x86_64.tar.gz"
      sha256 "048c7fb8bb9fac9eb8cd2239361dc47f7d3abdfd4961888a7ea28fb594479f5d"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
