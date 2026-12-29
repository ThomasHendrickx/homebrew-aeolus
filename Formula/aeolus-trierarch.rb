class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.52.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.1/aeolus-trierarch-darwin-arm64"
      sha256 "223c73e731e5a4e68372007d29e23fadae32fc1d9b2036ad412f45bb6719a28d"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.1/aeolus-trierarch-darwin-amd64"
      sha256 "c869860f4326c0d67c28ad6dd0e5e6563e778a68809228608367c919f211a6ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.1/aeolus-trierarch-linux-arm64"
      sha256 "da24eebd4ff7ff1eca53bea579c9f72d12bcea06ba447fb3b24dce0e808424b8"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.1/aeolus-trierarch-linux-amd64"
      sha256 "b39a20fb0a6ba4811cfe0ad589cb8a26810d6b29a65146372e37b76fab2aa166"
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
