class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.48.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.48.0/aeolus-trierarch-darwin-arm64"
      sha256 "415e20ce995d80555c6dad6a6a861a639a4143cc2cfff84cd528304b422244a6"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.48.0/aeolus-trierarch-darwin-amd64"
      sha256 "f927205dbadffe61fc0cd0140f0ebd269552ed1caf600186d88386549923b28f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.48.0/aeolus-trierarch-linux-arm64"
      sha256 "9b255e1f3a44d1413ffe94aac26985781f3892941ce53ad0f87ad2dbd7fcc276"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.48.0/aeolus-trierarch-linux-amd64"
      sha256 "c2db69882b33e08cf7e7625f4a89962e43c3ec06d5456440b6aeb5e84efc0337"
    end
  end

  def install
    binary = Dir["aeolus-trierarch-*"].first
    chmod 0555, binary
    bin.install binary => "aeolus-trierarch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aeolus-trierarch --version --json")
  end
end
