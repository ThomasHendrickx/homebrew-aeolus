class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.52.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.2/aeolus-trierarch-darwin-arm64"
      sha256 "d97f1d068822c49d2f1355b1f98934bd2f514d4b6e5ac07fb43ce5d36c4786d8"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.2/aeolus-trierarch-darwin-amd64"
      sha256 "3a6dc060143bb5da4b4c0eba6fa97bc7177c64763cd6d511e26d3c8100f56311"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.2/aeolus-trierarch-linux-arm64"
      sha256 "937cc1b0a2b28998537df3f2113215a54cbe19494709afc9dfe934eba060990b"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.2/aeolus-trierarch-linux-amd64"
      sha256 "73a31b4aee8f4608c199f28a02dc03e476b2a3c1737621ba24afbe7eaf784645"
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
