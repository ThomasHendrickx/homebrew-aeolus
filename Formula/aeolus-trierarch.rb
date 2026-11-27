class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.46.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.0/aeolus-trierarch-darwin-arm64"
      sha256 "20cbfd98ecc69c085d58add9f6374b188ce9aff294685a2b3c5398cd9138fac0"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.0/aeolus-trierarch-darwin-amd64"
      sha256 "e7b41ed03dbd122a559dcb2ccd1a3eebe0ad45bd593bc6c11018680e344948ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.0/aeolus-trierarch-linux-arm64"
      sha256 "456579f6c82ee31dc0b6d8bfccf70824b00566bfb8e6b1592834df375a49d532"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.0/aeolus-trierarch-linux-amd64"
      sha256 "8f0a3a3b08be1599594d193eb67be19e3cc7f94486a3f1c4bc189fcf2a77d798"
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
