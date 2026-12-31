class Hotcraft < Formula
  desc "Hot reload for C and C++: patches a running program on every save"
  homepage "https://github.com/hamdiwanis/hotcraft"
  url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.1.0/hcc-darwin-arm64.tar.gz"
  sha256 "0d73268af14c7c258686040d1bfa4ea01a70b2c46ba7b2c975bdd9f6de433c47"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.1.0/hcc-linux-amd64.tar.gz"
      sha256 "2eac6d32e979e86913d990306521a2cb2cfea420cf6350a3e02a06e01ad9418c"
    end
  end

  def install
    bin.install "hcc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hcc version")
  end
end
