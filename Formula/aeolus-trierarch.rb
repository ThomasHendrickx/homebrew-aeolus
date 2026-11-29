class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.47.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.47.0/aeolus-trierarch-darwin-arm64"
      sha256 "e21e434ccf7bfcac40197e69dd98b347003071430140978928a053e0a957ed79"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.47.0/aeolus-trierarch-darwin-amd64"
      sha256 "a4aac0b77c5f66a420fcd2e7a707ca079b31149ab3d22eba0d1acb614f3c9cdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.47.0/aeolus-trierarch-linux-arm64"
      sha256 "cd63ba788f2abbbb173aec67a6ae611eeaea3f68da00aa9772881bc95ccdefae"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.47.0/aeolus-trierarch-linux-amd64"
      sha256 "42044bbcaf700c6c5dccd69fdaf8ffc78cb8749c2c2b4209fa7eba043281532c"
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
