class Hotcraft < Formula
  desc "Hot reload for C and C++: patches a running program on every save"
  homepage "https://github.com/hamdiwanis/hotcraft"
  url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.2.1/hcc-darwin-arm64.tar.gz"
  sha256 "85785daa44ccabb2ac5246e94ca20ac7b1a916a50d48e10b891dd4775c03e833"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.2.1/hcc-linux-amd64.tar.gz"
      sha256 "ced9a26ece5c8166fa377e984bc45098d80ac4e26a3891fae918f245e48e16eb"
    end
    on_arm do
      depends_on arch: :arm64

      url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.2.1/hcc-linux-arm64.tar.gz"
      sha256 "7efda5ce70f3d410cb193cf500dabeb93800553e06ab1eb58821afc9f28f113e"
    end
  end

  def install
    bin.install "hcc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hcc version")
  end
end
