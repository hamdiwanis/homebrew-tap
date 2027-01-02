class Hotcraft < Formula
  desc "Hot reload for C and C++: patches a running program on every save"
  homepage "https://github.com/hamdiwanis/hotcraft"
  url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.2.0/hcc-darwin-arm64.tar.gz"
  sha256 "5ab8df2030c61eb33346799be00a236119cffd8241375c574764665bb73fa3b7"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.2.0/hcc-linux-amd64.tar.gz"
      sha256 "5a12db41fab615d07bbd685a003a39945ae8fa6380938336bb25e5c366912237"
    end
    on_arm do
      depends_on arch: :arm64

      url "https://github.com/hamdiwanis/hotcraft/releases/download/v0.2.0/hcc-linux-arm64.tar.gz"
      sha256 "d5e47809baabe776f6febebc048fe84453ed3223e20b215417e8544476b7f687"
    end
  end

  def install
    bin.install "hcc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hcc version")
  end
end
