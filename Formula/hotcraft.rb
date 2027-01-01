class Hotcraft < Formula
  desc "Hot reload for C and C++: patches a running program on every save"
  homepage "https://github.com/hamdiwanis/hotcraft"
  url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.1.1/hcc-darwin-arm64.tar.gz"
  sha256 "f5ee481767236362aa553b3dba29a13520c1b70f7e0c221020379fd4b53ff32f"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.1.1/hcc-linux-amd64.tar.gz"
      sha256 "6bf37bacd9c39e0caefbe7a030a75c674e418fec22b7112ecc0f23fcc4ce7fc6"
    end
  end

  def install
    bin.install "hcc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hcc version")
  end
end
