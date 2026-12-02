class Mddog < Formula
  desc "Render Markdown in the terminal the way a browser shows it"
  homepage "https://mddog.pages.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.8.0/mdd-macos-arm64.tar.gz"
      sha256 "7d6c1c6176c34efbdf06c5bfc8e6249bd2751b2da1cbd696f23415536cdc8896"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.8.0/mdd-macos-x86_64.tar.gz"
      sha256 "3bd62b51462dde76366084fe5d37126630815817c8b880879355a738c422e4eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/qu8n/mddog/releases/download/v1.8.0/mdd-linux-arm64.tar.gz"
      sha256 "b36b9f648df4b098516d5317f6f52154863ed86994783852f91bbbcfe2b8bc46"
    end
    on_intel do
      url "https://github.com/qu8n/mddog/releases/download/v1.8.0/mdd-linux-x86_64.tar.gz"
      sha256 "09d9302d3f049b50ef5392e769189f455723c11fd3a2bc4aa70a475017c6d9d5"
    end
  end

  def install
    bin.install "mdd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mdd --version")
  end
end
